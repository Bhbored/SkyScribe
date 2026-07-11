import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class SearchScreenHeader extends StatelessWidget {
  const SearchScreenHeader({
    super.key,
    required this.onClose,
    this.onEditFilters,
  });

  final VoidCallback onClose;
  final VoidCallback? onEditFilters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.spacingSm,
        context.spacingSm,
        context.containerMargin,
        context.spacingMd,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onClose,
            icon: const Icon(LucideIcons.x),
          ),
          SizedBox(width: context.spacingXs),
          Expanded(
            child: Text(
              'Search flights',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (onEditFilters != null)
            TextButton.icon(
              onPressed: onEditFilters,
              icon: const Icon(LucideIcons.slidersHorizontal, size: 18),
              label: const Text('Filters'),
            ),
        ],
      ),
    );
  }
}
