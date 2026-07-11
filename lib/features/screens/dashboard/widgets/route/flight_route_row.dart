import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/domain/entities/flight.dart';
import 'package:skyscribe/features/screens/dashboard/utils/flight_utils.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/route/airport_block.dart';

class FlightRouteRow extends StatelessWidget {
  const FlightRouteRow({super.key, required this.flight});

  final Flight flight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AirportBlock(
            code: flight.fromCode,
            city: flight.fromCity,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: context.spacingSm),
          child: SizedBox(
            width: 72,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Divider(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                      height: 1,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: context.spacingXs),
                      color: colorScheme.surface,
                      child: Icon(
                        LucideIcons.plane,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.spacingXs),
                Text(
                  stopsLabel(flight.stops),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: flight.stops == 0
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: AirportBlock(
            code: flight.toCode,
            city: flight.toCity,
            alignEnd: true,
          ),
        ),
      ],
    );
  }
}
