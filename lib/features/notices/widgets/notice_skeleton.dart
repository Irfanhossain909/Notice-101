import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/shared/widgets/app_shimmer.dart';

/// Skeleton loading list matching the reference image and [NoticeCard] dimensions.
class NoticeSkeleton extends StatelessWidget {
  const NoticeSkeleton({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.lg,
        AppSizes.sm,
        AppSizes.lg,
        AppSizes.xxl,
      ),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSizes.md),
      itemBuilder: (_, _) => Container(
        padding: const EdgeInsets.all(AppSizes.lg),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          border: Border.all(color: colorScheme.outline),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppShimmer(
              width: AppSizes.iconBoxSize,
              height: AppSizes.iconBoxSize,
              borderRadius: AppSizes.radiusMd,
            ),
            SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(width: 190, height: 15),
                  SizedBox(height: AppSizes.sm),
                  AppShimmer(width: 120, height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
