import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/features/notices/widgets/notice_card.dart';

/// Pull-to-refresh scrollable list of [NoticeCard] items.
class NoticeList extends StatelessWidget {
  const NoticeList({
    super.key,
    required this.notices,
    required this.expandedNoticeId,
    required this.languageCode,
    required this.onRefresh,
    required this.onTapNotice,
    required this.onToggleReadSwipe,
    this.onAttachmentTap,
  });

  final List<NoticeModel> notices;
  final String? expandedNoticeId;
  final String languageCode;
  final Future<void> Function() onRefresh;
  final ValueChanged<NoticeModel> onTapNotice;
  final ValueChanged<NoticeModel> onToggleReadSwipe;
  final ValueChanged<String>? onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: Theme.of(context).colorScheme.primary,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSizes.lg,
          AppSizes.sm,
          AppSizes.lg,
          AppSizes.xxxl,
        ),
        itemCount: notices.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSizes.md),
        itemBuilder: (_, index) {
          final notice = notices[index];
          return NoticeCard(
            notice: notice,
            isExpanded: expandedNoticeId == notice.id,
            languageCode: languageCode,
            onTap: () => onTapNotice(notice),
            onToggleReadSwipe: () => onToggleReadSwipe(notice),
            onAttachmentTap: onAttachmentTap,
          );
        },
      ),
    );
  }
}
