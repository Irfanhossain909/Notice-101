import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/shared/widgets/app_button.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Reusable error state widget matching the reference UI with a soft error
/// icon circle and pill-shaped Retry button.
class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.retryLabel,
    required this.onRetry,
    this.icon = Icons.warning_amber_rounded,
  });

  final String title;
  final String subtitle;
  final String retryLabel;
  final VoidCallback onRetry;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final circleBg =
        isDark ? AppColors.errorSoftDark : AppColors.errorSoftLight;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSizes.emptyIconCircle,
              height: AppSizes.emptyIconCircle,
              decoration: BoxDecoration(
                color: circleBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: AppSizes.iconSizeLg,
                color: isDark ? AppColors.error : AppColors.lightTextPrimary,
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            AppText(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.sm),
            AppText(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall,
              fontSize: AppSizes.fontMd,
              textAlign: TextAlign.center,
              height: 1.4,
            ),
            const SizedBox(height: AppSizes.xl),
            AppButton(
              label: retryLabel,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
