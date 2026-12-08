import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/shared/widgets/app_button.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Reusable empty state widget matching the calm, minimal reference UI.
class AppEmptyWidget extends StatelessWidget {
  const AppEmptyWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.campaign_rounded,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final circleBg = isDark
        ? AppColors.primary.withValues(alpha: 0.16)
        : AppColors.primarySoft;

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
                color: isDark
                    ? AppColors.primarySoft
                    : AppColors.lightTextSecondary,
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
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSizes.xl),
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                isOutlined: true,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
