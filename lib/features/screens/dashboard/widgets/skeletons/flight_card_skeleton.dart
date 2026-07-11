import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class FlightCardSkeleton extends StatelessWidget {
  const FlightCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
                Bone.square(size: 40, borderRadius: BorderRadius.circular(context.radiusMd)),
                SizedBox(width: context.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(words: 2, style: theme.textTheme.titleMedium),
                      SizedBox(height: context.spacingXs),
                      Bone.text(words: 1, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                Bone(
                  width: 72,
                  height: 32,
                  borderRadius: BorderRadius.circular(context.radiusFull),
                ),
                SizedBox(width: context.spacingXs),
                Bone.circle(size: 40),
              ],
            ),
            SizedBox(height: context.spacingLg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(words: 1, style: theme.textTheme.headlineSmall),
                      Bone.text(words: 1, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: context.spacingSm),
                  child: Bone(
                    width: 72,
                    height: 24,
                    borderRadius: BorderRadius.circular(context.radiusSm),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Bone.text(words: 1, style: theme.textTheme.headlineSmall),
                      Bone.text(words: 1, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: context.spacingMd),
            Wrap(
              spacing: context.spacingSm,
              runSpacing: context.spacingSm,
              children: [
                Bone(
                  width: 148,
                  height: 32,
                  borderRadius: BorderRadius.circular(context.radiusFull),
                ),
                Bone(
                  width: 88,
                  height: 32,
                  borderRadius: BorderRadius.circular(context.radiusFull),
                ),
                Bone(
                  width: 72,
                  height: 32,
                  borderRadius: BorderRadius.circular(context.radiusFull),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FlightCardsSkeletonList extends StatelessWidget {
  const FlightCardsSkeletonList({
    super.key,
    this.itemCount = 4,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          context.containerMargin,
          0,
          context.containerMargin,
          context.spacingXl,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: context.spacingMd),
        itemBuilder: (_, _) => const FlightCardSkeleton(),
      ),
    );
  }
}
