import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/features/notices/controllers/notice_controller.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/features/notices/widgets/notice_empty_state.dart';
import 'package:notice_101/features/notices/widgets/notice_filter.dart';
import 'package:notice_101/features/notices/widgets/notice_list.dart';
import 'package:notice_101/features/notices/widgets/notice_skeleton.dart';
import 'package:notice_101/shared/widgets/app_app_bar.dart';
import 'package:notice_101/shared/widgets/app_error_widget.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Main single-screen Student Notice Board.
class NoticeView extends GetView<NoticeController> {
  const NoticeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppAppBar(
        title: AppStrings.notices.tr,
        subtitle: Obx(() {
          final count = controller.unreadCount.value;
          if (count <= 0) return const SizedBox.shrink();
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.sm,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppSizes.radiusPill),
            ),
            child: AppText(
              '$count',
              color: colorScheme.primary,
              fontSize: AppSizes.fontSm,
              fontWeight: FontWeight.w700,
            ),
          );
        }),
        actions: [
          Obx(() => TextButton(
                onPressed: controller.toggleLanguage,
                child: AppText(
                  controller.languageCode.value == 'bn' ? 'EN' : 'বাং',
                  color: colorScheme.primary,
                  fontSize: AppSizes.fontSm,
                  fontWeight: FontWeight.w700,
                ),
              )),
          Obx(() => IconButton(
                tooltip: 'Toggle theme',
                onPressed: controller.toggleTheme,
                icon: Icon(
                  controller.isDarkMode.value
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              )),
          if (kDebugMode)
            PopupMenuButton<String>(
              icon: const Icon(Icons.bug_report_outlined),
              tooltip: 'Mock API Debug Controls',
              onSelected: (value) {
                switch (value) {
                  case '5s':
                    controller.simulateFiveSecondLoading();
                  case 'fail_load':
                    controller.simulateLoadFailureOnce();
                  case 'fail_read':
                    controller.simulateReadFailureOnce();
                  case 'fail_read_all':
                    controller.simulateReadAllFailureOnce();
                  case 'empty':
                    controller.simulateEmptyOnce();
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: '5s',
                  child: AppText(AppStrings.debugSimulate5s.tr),
                ),
                PopupMenuItem(
                  value: 'fail_load',
                  child: AppText(AppStrings.debugFailLoad.tr),
                ),
                PopupMenuItem(
                  value: 'fail_read',
                  child: AppText(AppStrings.debugFailRead.tr),
                ),
                PopupMenuItem(
                  value: 'fail_read_all',
                  child: AppText(AppStrings.debugFailReadAll.tr),
                ),
                PopupMenuItem(
                  value: 'empty',
                  child: AppText(AppStrings.debugEmptyOnce.tr),
                ),
              ],
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Obx(() => NoticeFilter(
                  selectedFilter: controller.selectedFilter.value,
                  unreadCount: controller.unreadCount.value,
                  selectedCategory: controller.selectedCategory.value,
                  isMarkingAll: controller.isMarkingAll.value,
                  onSelectFilter: controller.selectFilter,
                  onSelectCategory: controller.selectCategory,
                  onMarkAllRead: controller.markAllAsRead,
                )),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value && controller.notices.isEmpty) {
                  return const NoticeSkeleton();
                }

                final err = controller.errorMessage.value;
                if (err != null && controller.notices.isEmpty) {
                  return AppErrorWidget(
                    title: AppStrings.loadErrorTitle.tr,
                    subtitle: err,
                    retryLabel: AppStrings.retry.tr,
                    onRetry: () => controller.loadNotices(showSkeleton: true),
                  );
                }

                final items = controller.visibleNotices;
                if (items.isEmpty) {
                  return NoticeEmptyState(
                    filterType: controller.selectedFilter.value,
                    onShowAll: () =>
                        controller.selectFilter(NoticeFilterType.all),
                  );
                }

                return NoticeList(
                  notices: items,
                  expandedNoticeId: controller.expandedNoticeId.value,
                  languageCode: controller.languageCode.value,
                  onRefresh: controller.refreshNotices,
                  onTapNotice: controller.onTapNotice,
                  onToggleReadSwipe: controller.toggleReadBySwipe,
                  onAttachmentTap: controller.onAttachmentTap,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
