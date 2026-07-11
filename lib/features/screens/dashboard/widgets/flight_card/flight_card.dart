import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/entities/flight.dart';
import 'package:skyscribe/domain/providers/bookmarks_provider.dart';
import 'package:skyscribe/features/screens/dashboard/utils/flight_utils.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/flight_card/flight_meta_chip.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/flight_card/flight_price_tag.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/route/flight_route_row.dart';

class FlightCard extends ConsumerWidget {
  const FlightCard({super.key, required this.flight});

  final Flight flight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dateFormat = DateFormat('MMM d • h:mm a');
    final duration = formatFlightDuration(
      flight.departureDate,
      flight.arrivalDate,
    );
    final isBookmarked = ref.watch(
      bookmarksProvider.select(
        (async) =>
            async.value?.any((bookmark) => bookmark.flightId == flight.id) ??
            false,
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radiusLg),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(context.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(context.radiusMd),
                  ),
                  child: Icon(
                    LucideIcons.plane,
                    size: 20,
                    color: colorScheme.primary,
                  ),
                ),
                SizedBox(width: context.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        flight.airline,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        flight.flightNumber,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                FlightPriceTag(price: flight.price, currency: flight.currency),
                IconButton(
                  onPressed: () => _toggleBookmark(ref, isBookmarked),
                  icon: Icon(
                    LucideIcons.star,
                    size: 20,
                    color: isBookmarked
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: isBookmarked
                        ? colorScheme.primaryContainer.withValues(alpha: 0.35)
                        : null,
                  ),
                ),
              ],
            ),
            SizedBox(height: context.spacingLg),
            FlightRouteRow(flight: flight),
            SizedBox(height: context.spacingMd),
            Wrap(
              spacing: context.spacingSm,
              runSpacing: context.spacingSm,
              children: [
                FlightMetaChip(
                  icon: LucideIcons.calendar,
                  label: dateFormat.format(flight.departureDate),
                ),
                FlightMetaChip(icon: LucideIcons.clock, label: duration),
                FlightMetaChip(
                  icon: LucideIcons.plane,
                  label: stopsLabel(flight.stops),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _toggleBookmark(WidgetRef ref, bool isBookmarked) {
    final notifier = ref.read(bookmarksProvider.notifier);
    if (isBookmarked) {
      notifier.remove(flight.id);
    } else {
      notifier.add(flight);
    }
  }
}
