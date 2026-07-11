import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class SearchPromptState extends StatelessWidget {
  const SearchPromptState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.spacingLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(context.radiusXl),
              ),
              child: Icon(
                LucideIcons.search,
                size: 28,
                color: colorScheme.primary,
              ),
            ),
            SizedBox(height: context.spacingMd),
            Text(
              'Ready to search',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: context.spacingSm),
            Text(
              'Set your route and tap Search. OpenAI will search the web '
              'and return flights with estimated fares.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
