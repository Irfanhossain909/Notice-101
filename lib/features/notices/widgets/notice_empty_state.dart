import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/shared/widgets/app_empty_widget.dart';

/// Feature-level empty state handling both All-empty and Unread-empty ("You're all caught up").
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({
    super.key,
    required this.filterType,
    this.onShowAll,
  });

  final NoticeFilterType filterType;
  final VoidCallback? onShowAll;

  @override
  Widget build(BuildContext context) {
    final isUnreadFilter = filterType == NoticeFilterType.unread;
    return AppEmptyWidget(
      icon: isUnreadFilter
          ? Icons.done_all_rounded
          : Icons.campaign_rounded,
      title: isUnreadFilter
          ? AppStrings.allCaughtUpTitle.tr
          : AppStrings.noNoticesTitle.tr,
      subtitle: isUnreadFilter
          ? AppStrings.allCaughtUpSubtitle.tr
          : AppStrings.noNoticesSubtitle.tr,
      actionLabel: isUnreadFilter ? AppStrings.all.tr : null,
      onAction: isUnreadFilter ? onShowAll : null,
    );
  }
}
