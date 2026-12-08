import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

enum AppSnackbarType { info, success, warning, error }

/// Centralized snackbar helper using GetX for consistent feedback & Retry/Undo actions.
abstract final class AppSnackbar {
  static void show({
    required String message,
    AppSnackbarType type = AppSnackbarType.info,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    try {
      if (Get.overlayContext == null) {
        return;
      }
    } catch (_) {
      return;
    }
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    final IconData iconData;
    final Color accentColor;
    switch (type) {
      case AppSnackbarType.success:
        iconData = Icons.check_circle_outline_rounded;
        accentColor = AppColors.success;
      case AppSnackbarType.warning:
        iconData = Icons.info_outline_rounded;
        accentColor = AppColors.warning;
      case AppSnackbarType.error:
        iconData = Icons.error_outline_rounded;
        accentColor = AppColors.error;
      case AppSnackbarType.info:
        iconData = Icons.notifications_none_rounded;
        accentColor = AppColors.snackbarAction;
    }

    Get.rawSnackbar(
      messageText: Row(
        children: [
          Icon(iconData, color: accentColor, size: 18),
          const SizedBox(width: AppSizes.sm),
          Expanded(
            child: AppText(
              message,
              color: Colors.white,
              fontSize: AppSizes.fontMd,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      mainButton: (actionLabel != null && onAction != null)
          ? TextButton(
              onPressed: () {
                if (Get.isSnackbarOpen) {
                  Get.closeCurrentSnackbar();
                }
                onAction();
              },
              child: AppText(
                actionLabel.toUpperCase(),
                color: AppColors.snackbarAction,
                fontSize: AppSizes.fontSm,
                fontWeight: FontWeight.w700,
              ),
            )
          : null,
      backgroundColor: AppColors.snackbarBackground,
      borderRadius: AppSizes.radiusMd,
      margin: const EdgeInsets.all(AppSizes.lg),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md,
      ),
      snackPosition: SnackPosition.BOTTOM,
      duration: duration,
      isDismissible: true,
    );
  }
}
