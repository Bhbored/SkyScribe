import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';
import 'package:skyscribe/features/screens/dashboard/widgets/states/search_state_panel.dart';

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({
    super.key,
    this.message,
    this.onLoadMore,
    this.isLoadingMore = false,
    this.showLoadMore = false,
  });

  final String? message;
  final VoidCallback? onLoadMore;
  final bool isLoadingMore;
  final bool showLoadMore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SearchStatePanel(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            LucideIcons.plane,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          SizedBox(height: context.spacingMd),
          Text(
            'No matching flights',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: context.spacingSm),
          Text(
            message ?? 'Try adjusting your filters and search again.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (showLoadMore) ...[
            SizedBox(height: context.spacingMd),
            FilledButton.tonal(
              onPressed: isLoadingMore ? null : onLoadMore,
              child: isLoadingMore
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Find more options'),
            ),
          ],
        ],
      ),
    );
  }
}
