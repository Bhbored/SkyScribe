import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyscribe/core/network/dtos/request/flight_request.dart';
import 'package:skyscribe/core/network/services/openai_flight_search_service.dart';
import 'package:skyscribe/domain/entities/entities.dart';

part 'search_flight_provider.g.dart';

Duration? retry(int _, Object _) => null;

@Riverpod(keepAlive: true, retry: retry)
class SearchFlight extends _$SearchFlight {
  FlightSearchRequest? _lastRequest;

  @override
  Future<PaginatedFlights> build() async => PaginatedFlights.empty();

  Future<PaginatedFlights> search(FlightSearchRequest request) async {
    _lastRequest = request;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(openAiFlightSearchServiceProvider);
      return service.search(request);
    });
    return state.value ?? PaginatedFlights.empty();
  }

  Future<void> loadMore() async {
    final current = state.value;
    final lastRequest = _lastRequest;
    if (current == null || lastRequest == null || !current.hasMore) return;
    if (state.isLoading) return;

    try {
      final service = ref.read(openAiFlightSearchServiceProvider);
      final nextPage = await service.searchMore(lastRequest, current);
      state = AsyncData(nextPage);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  void clear() {
    _lastRequest = null;
    state = AsyncData(PaginatedFlights.empty());
  }
}
