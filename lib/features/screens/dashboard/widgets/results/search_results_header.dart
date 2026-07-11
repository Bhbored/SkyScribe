import 'package:flutter/material.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/entities/paginated_flights.dart';

class SearchResultsHeader extends StatelessWidget {
  const SearchResultsHeader({super.key, required this.page});

  final PaginatedFlights page;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${page.count} flight${page.count == 1 ? '' : 's'} found',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        if (page.notes != null && page.notes!.isNotEmpty) ...[
          SizedBox(height: context.spacingXs),
          Text(
            page.notes!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
