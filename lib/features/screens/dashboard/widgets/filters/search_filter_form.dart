import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/filters/search_filter_field.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/filters/search_filter_section.dart';

class SearchFilterForm extends StatelessWidget {
  const SearchFilterForm({
    super.key,
    required this.depIataController,
    required this.arrIataController,
    required this.flightDateController,
    required this.airlineIataController,
    required this.priceMinController,
    required this.priceMaxController,
    required this.limitController,
    required this.onSearch,
    required this.onTryExample,
    required this.isSearching,
  });

  final TextEditingController depIataController;
  final TextEditingController arrIataController;
  final TextEditingController flightDateController;
  final TextEditingController airlineIataController;
  final TextEditingController priceMinController;
  final TextEditingController priceMaxController;
  final TextEditingController limitController;
  final VoidCallback onSearch;
  final VoidCallback onTryExample;
  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        context.containerMargin,
        context.spacingMd,
        context.containerMargin,
        context.spacingXl,
      ),
      children: [
        Text(
          'Find a flight',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: context.spacingXs),
        Text(
          'Searches the web through OpenAI and returns flights with '
          'estimated fares. Add your OpenAI API key in .env to get started.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: context.spacingLg),
        SearchFilterSection(
          title: 'Route',
          subtitle: 'Departure, arrival, and date',
          icon: LucideIcons.mapPin,
          initiallyExpanded: true,
          children: [
            SearchFilterField(
              label: 'Departure IATA',
              controller: depIataController,
              hint: 'e.g. BRU',
            ),
            SizedBox(height: context.spacingMd),
            SearchFilterField(
              label: 'Arrival IATA',
              controller: arrIataController,
              hint: 'e.g. BEY',
            ),
            SizedBox(height: context.spacingMd),
            SearchFilterField(
              label: 'Flight date',
              controller: flightDateController,
              hint: 'YYYY-MM-DD',
            ),
          ],
        ),
        SizedBox(height: context.spacingMd),
        SearchFilterSection(
          title: 'Optional',
          subtitle: 'Airline, price range, result count',
          icon: LucideIcons.slidersHorizontal,
          children: [
            SearchFilterField(
              label: 'Airline IATA',
              controller: airlineIataController,
              hint: 'e.g. ME',
            ),
            SizedBox(height: context.spacingMd),
            SearchFilterField(
              label: 'Min price (USD)',
              controller: priceMinController,
              hint: 'e.g. 150',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: context.spacingMd),
            SearchFilterField(
              label: 'Max price (USD)',
              controller: priceMaxController,
              hint: 'e.g. 500',
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: context.spacingMd),
            SearchFilterField(
              label: 'Max results',
              controller: limitController,
              hint: '5',
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        SizedBox(height: context.spacingLg),
        OutlinedButton.icon(
          onPressed: isSearching ? null : onTryExample,
          icon: const Icon(LucideIcons.sparkles, size: 18),
          label: const Text('Try example (BRU → BEY)'),
        ),
        SizedBox(height: context.spacingMd),
        FilledButton.icon(
          onPressed: isSearching ? null : onSearch,
          icon: const Icon(LucideIcons.search, size: 18),
          label: const Text('Search flights'),
        ),
      ],
    );
  }
}
