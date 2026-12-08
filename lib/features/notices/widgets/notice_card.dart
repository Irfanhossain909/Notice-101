import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/core/helpers/date_time_helper.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Expandable notice card matching the reference UI.
/// Never navigates to a separate detail screen; expands in place.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.languageCode,
    required this.onTap,
    required this.onToggleReadSwipe,
    this.onAttachmentTap,
  });

  final NoticeModel notice;
  final bool isExpanded;
  final String languageCode;
  final VoidCallback onTap;
  final VoidCallback onToggleReadSwipe;
  final ValueChanged<String>? onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isUnread = !notice.isRead;
    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final formattedTime = DateTimeHelper.formatPublishedAt(notice.publishedAt);
    final categoryLabel = _localizedCategory(notice.category);

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onToggleReadSwipe();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isUnread
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              color: colorScheme.primary,
              size: 20,
            ),
            const SizedBox(width: AppSizes.xs),
            AppText(
              isUnread ? AppStrings.markedAsRead.tr : AppStrings.markedAsUnread.tr,
              color: colorScheme.primary,
              fontSize: AppSizes.fontSm,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isUnread
              ? colorScheme.surface
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          border: Border.all(
            color: isExpanded
                ? colorScheme.primary.withValues(alpha: 0.55)
                : (isUnread
                    ? colorScheme.outline
                    : colorScheme.outline.withValues(alpha: 0.6)),
            width: isExpanded ? 1.4 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryIconBox(
                        category: notice.category,
                        isUnread: isUnread,
                      ),
                      const SizedBox(width: AppSizes.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isUnread) ...[
                                  Container(
                                    margin: const EdgeInsets.only(
                                      top: 6,
                                      right: 6,
                                    ),
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                                Expanded(
                                  child: AppText(
                                    title,
                                    fontSize: AppSizes.fontLg,
                                    fontWeight: isUnread
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isUnread
                                        ? colorScheme.onSurface
                                        : colorScheme.onSurface
                                            .withValues(alpha: 0.72),
                                    maxLines: isExpanded ? 4 : 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSizes.xs),
                            AppText(
                              '$formattedTime · $categoryLabel',
                              style: Theme.of(context).textTheme.bodySmall,
                              fontSize: AppSizes.fontSm,
                              color: colorScheme.onSurface
                                  .withValues(alpha: isUnread ? 0.65 : 0.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSizes.sm),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (isUnread)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.sm,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.14),
                                borderRadius:
                                    BorderRadius.circular(AppSizes.radiusPill),
                              ),
                              child: AppText(
                                AppStrings.newBadge.tr,
                                color: colorScheme.primary,
                                fontSize: AppSizes.fontXs,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                          else
                            Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 20,
                              color: colorScheme.onSurface.withValues(alpha: 0.45),
                            ),
                        ],
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(top: AppSizes.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(
                                  height: 1,
                                  color: colorScheme.outline
                                      .withValues(alpha: 0.65),
                                ),
                                const SizedBox(height: AppSizes.md),
                                AppText(
                                  body,
                                  fontSize: AppSizes.fontMd,
                                  height: 1.5,
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.88),
                                ),
                                if (notice.attachmentUrl != null &&
                                    notice.attachmentUrl!.isNotEmpty) ...[
                                  const SizedBox(height: AppSizes.md),
                                  ActionChip(
                                    avatar: Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: colorScheme.primary,
                                    ),
                                    label: AppText(
                                      AppStrings.attachmentLabel.tr,
                                      fontSize: AppSizes.fontSm,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.primary,
                                    ),
                                    backgroundColor:
                                        AppColors.primary.withValues(alpha: 0.1),
                                    side: BorderSide(
                                      color: colorScheme.primary
                                          .withValues(alpha: 0.3),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.radiusPill,
                                      ),
                                    ),
                                    onPressed: () => onAttachmentTap
                                        ?.call(notice.attachmentUrl!),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _localizedCategory(String category) {
    switch (category.toLowerCase()) {
      case 'classes':
        return AppStrings.catClasses.tr;
      case 'exams':
        return AppStrings.catExams.tr;
      case 'events':
        return AppStrings.catEvents.tr;
      default:
        return AppStrings.catGeneral.tr;
    }
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({
    required this.category,
    required this.isUnread,
  });

  final String category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final IconData icon;
    switch (category.toLowerCase()) {
      case 'exams':
        icon = Icons.assignment_outlined;
      case 'classes':
        icon = Icons.videocam_outlined;
      case 'events':
        icon = Icons.event_note_outlined;
      default:
        icon = Icons.campaign_outlined;
    }

    return Container(
      width: AppSizes.iconBoxSize,
      height: AppSizes.iconBoxSize,
      decoration: BoxDecoration(
        color: isUnread
            ? colorScheme.primary.withValues(alpha: 0.14)
            : colorScheme.onSurface.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: AppSizes.iconSizeMd,
        color: isUnread
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.45),
      ),
    );
  }
}
