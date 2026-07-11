import 'package:flutter/material.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class SearchLoadingOverlay extends StatelessWidget {
  const SearchLoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: colorScheme.primary),
          SizedBox(height: context.spacingMd),
          Text(
            'Searching flights…',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
