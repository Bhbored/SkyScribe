import 'package:flutter/material.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class FlightPriceTag extends StatelessWidget {
  const FlightPriceTag({
    super.key,
    required this.price,
    required this.currency,
  });

  final double price;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    if (price <= 0) {
      return const SizedBox.shrink();
    }
    final symbol = currency == 'USD' ? '\$' : currency;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacingMd,
        vertical: context.spacingSm,
      ),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(context.radiusFull),
      ),
      child: Text(
        '$symbol${price.toStringAsFixed(0)}',
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }
}
