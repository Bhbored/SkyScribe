import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/core/enums/enums.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/domain/entities/paginated_flights.dart';
import 'package:skyscribe/domain/providers/search_flight_provider.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/filters/search_filter_form.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/flight_card/flight_card.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/header/search_screen_header.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/results/search_results_header.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/states/search_empty_state.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/states/search_error_state.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/states/search_loading_overlay.dart';
import 'package:skyscribe/features/shared/snack_bar/app_snack_bar.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _depIataController = TextEditingController();
  final _arrIataController = TextEditingController();
  final _flightDateController = TextEditingController();
  final _airlineIataController = TextEditingController();
  final _priceMinController = TextEditingController();
  final _priceMaxController = TextEditingController();
  final _limitController = TextEditingController();

  bool _hasSearched = false;
  bool _showFilters = true;
  bool _isLoadingMore = false;

  @override
  void dispose() {
    _depIataController.dispose();
    _arrIataController.dispose();
    _flightDateController.dispose();
    _airlineIataController.dispose();
    _priceMinController.dispose();
    _priceMaxController.dispose();
    _limitController.dispose();
    super.dispose();
  }

  String? _optionalValue(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  int _optionalInt(String value, int fallback) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return fallback;
    return int.tryParse(trimmed) ?? fallback;
  }

  double? _optionalDouble(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return double.tryParse(trimmed);
  }

  FlightSearchRequest _buildRequest() {
    return FlightSearchRequest(
      depIata: _optionalValue(_depIataController.text),
      arrIata: _optionalValue(_arrIataController.text),
      flightDate: _optionalValue(_flightDateController.text),
      airlineIata: _optionalValue(_airlineIataController.text),
      priceMin: _optionalDouble(_priceMinController.text),
      priceMax: _optionalDouble(_priceMaxController.text),
      limit: _optionalInt(_limitController.text, 5).clamp(1, 10),
    );
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(RegExp(r'^Exception:\s*'), '');
  }

  bool _validateSearch() {
    final checks = <(String, String?)>[
      ('Departure IATA', _optionalValue(_depIataController.text)),
      ('Arrival IATA', _optionalValue(_arrIataController.text)),
    ];

    for (final (label, value) in checks) {
      if (value == null) continue;
      if (!RegExp(r'^[A-Za-z]{3}$').hasMatch(value)) {
        AppSnackBar.show(
          context,
          message: '$label must be a 3-letter airport code (e.g. BRU, BEY).',
          variant: AppSnackBarVariant.warning,
        );
        return false;
      }
    }

    final priceMin = _optionalDouble(_priceMinController.text);
    final priceMax = _optionalDouble(_priceMaxController.text);
    if (priceMin != null && priceMax != null && priceMin > priceMax) {
      AppSnackBar.show(
        context,
        message: 'Min price cannot be greater than max price.',
        variant: AppSnackBarVariant.warning,
      );
      return false;
    }

    final request = _buildRequest();
    if (!request.hasCriteria) {
      AppSnackBar.show(
        context,
        message: 'Add at least one filter before searching.',
        variant: AppSnackBarVariant.warning,
      );
      return false;
    }

    return true;
  }

  void _fillExample() {
    _depIataController.text = 'BRU';
    _arrIataController.text = 'BEY';
    _flightDateController.text = '';
    _airlineIataController.clear();
    _priceMinController.clear();
    _priceMaxController.clear();
    _limitController.clear();
  }

  Future<void> _onSearch() async {
    FocusScope.of(context).unfocus();
    if (!_validateSearch()) return;

    final request = _buildRequest();

    setState(() {
      _hasSearched = true;
      _showFilters = false;
    });

    try {
      await ref.read(searchFlightProvider.notifier).search(request);
      if (!mounted) return;

      final state = ref.read(searchFlightProvider);
      if (state.hasError) {
        AppSnackBar.show(
          context,
          message: _errorMessage(state.error!),
          variant: AppSnackBarVariant.error,
        );
      }
    } catch (error) {
      if (!mounted) return;
      AppSnackBar.show(
        context,
        message: _errorMessage(error),
        variant: AppSnackBarVariant.error,
      );
    }
  }

  Future<void> _onLoadMore() async {
    setState(() => _isLoadingMore = true);
    await ref.read(searchFlightProvider.notifier).loadMore();
    if (!mounted) return;
    setState(() => _isLoadingMore = false);
  }

  bool _showFiltersPanel(bool isLoading) {
    return !isLoading && (_showFilters || !_hasSearched);
  }

  String? _emptyMessage(PaginatedFlights page) {
    if (page.notes != null && page.notes!.isNotEmpty) {
      return page.notes;
    }
    return 'OpenAI could not find flights for this search. '
        'Try a different route or date.';
  }

  Widget _buildFilters() {
    return SearchFilterForm(
      depIataController: _depIataController,
      arrIataController: _arrIataController,
        flightDateController: _flightDateController,
        airlineIataController: _airlineIataController,
        priceMinController: _priceMinController,
        priceMaxController: _priceMaxController,
        limitController: _limitController,
      onSearch: _onSearch,
      onTryExample: _fillExample,
      isSearching: false,
    );
  }

  Widget _buildResults(AsyncValue<PaginatedFlights> searchState) {
    return searchState.when(
      data: (page) {
        if (page.items.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.containerMargin,
              ),
              child: SearchEmptyState(
                message: _emptyMessage(page),
                showLoadMore: page.hasMore,
                isLoadingMore: _isLoadingMore,
                onLoadMore: _onLoadMore,
              ),
            ),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.fromLTRB(
            context.containerMargin,
            context.spacingMd,
            context.containerMargin,
            context.spacingXl,
          ),
          itemCount: page.items.length + 1 + (page.hasMore ? 1 : 0),
          separatorBuilder: (_, index) {
            if (index == 0) return SizedBox(height: context.spacingMd);
            return SizedBox(height: context.spacingMd);
          },
          itemBuilder: (context, index) {
            if (index == 0) {
              return SearchResultsHeader(page: page);
            }
            if (index <= page.items.length) {
              return FlightCard(flight: page.items[index - 1]);
            }
            return FilledButton.tonal(
              onPressed: _isLoadingMore ? null : _onLoadMore,
              child: _isLoadingMore
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Find more options'),
            );
          },
        );
      },
      loading: () => const SearchLoadingOverlay(),
      error: (error, _) => Center(
        child: SearchErrorState(
          message: _errorMessage(error),
          onRetry: _onSearch,
        ),
      ),
    );
  }

  Widget _buildBody(
    AsyncValue<PaginatedFlights> searchState,
    bool isLoading,
    bool showFilters,
  ) {
    if (isLoading) {
      return const SearchLoadingOverlay();
    }

    if (showFilters) {
      return _buildFilters();
    }

    return _buildResults(searchState);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final searchState = ref.watch(searchFlightProvider);
    final isLoading = searchState.isLoading && !searchState.hasValue;
    final showFilters = _showFiltersPanel(isLoading);

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLow,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SearchScreenHeader(
                  onClose: () => Navigator.of(context).pop(),
                  onEditFilters: !showFilters && _hasSearched
                      ? () => setState(() => _showFilters = true)
                      : null,
                ),
                Expanded(
                  child: _buildBody(searchState, isLoading, showFilters),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
