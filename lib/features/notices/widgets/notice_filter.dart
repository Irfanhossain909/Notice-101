import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/features/notices/models/notice_model.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Filter bar with All / Unread pills, Mark All Read action, and category chips.
class NoticeFilter extends StatelessWidget {
  const NoticeFilter({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.selectedCategory,
    required this.isMarkingAll,
    required this.onSelectFilter,
    required this.onSelectCategory,
    required this.onMarkAllRead,
  });

  final NoticeFilterType selectedFilter;
  final int unreadCount;
  final String selectedCategory;
  final bool isMarkingAll;
  final ValueChanged<NoticeFilterType> onSelectFilter;
  final ValueChanged<String> onSelectCategory;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final categories = <(String key, String label)>[
      ('all', AppStrings.catAll.tr),
      ('classes', AppStrings.catClasses.tr),
      ('exams', AppStrings.catExams.tr),
      ('general', AppStrings.catGeneral.tr),
      ('events', AppStrings.catEvents.tr),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.lg,
        AppSizes.xs,
        AppSizes.lg,
        AppSizes.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _FilterChipPill(
                label: AppStrings.all.tr,
                selected: selectedFilter == NoticeFilterType.all,
                onTap: () => onSelectFilter(NoticeFilterType.all),
              ),
              const SizedBox(width: AppSizes.sm),
              _FilterChipPill(
                label: unreadCount > 0
                    ? '${AppStrings.unread.tr} ($unreadCount)'
                    : AppStrings.unread.tr,
                selected: selectedFilter == NoticeFilterType.unread,
                onTap: () => onSelectFilter(NoticeFilterType.unread),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: (unreadCount > 0 && !isMarkingAll)
                    ? onMarkAllRead
                    : null,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.sm,
                    vertical: AppSizes.xs,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: isMarkingAll
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colorScheme.primary,
                          ),
                        ),
                      )
                    : Icon(
                        Icons.done_all_rounded,
                        size: 16,
                        color: unreadCount > 0
                            ? colorScheme.primary
                            : colorScheme.onSurface.withValues(alpha: 0.35),
                      ),
                label: AppText(
                  AppStrings.markAllRead.tr,
                  fontSize: AppSizes.fontSm,
                  fontWeight: FontWeight.w600,
                  color: unreadCount > 0
                      ? colorScheme.primary
                      : colorScheme.onSurface.withValues(alpha: 0.35),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.sm),
          SizedBox(
            height: 32,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSizes.sm),
              itemBuilder: (_, index) {
                final item = categories[index];
                final isSelected = selectedCategory == item.$1;
                return ChoiceChip(
                  label: AppText(
                    item.$2,
                    fontSize: AppSizes.fontXs,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.onSurface.withValues(alpha: 0.72),
                  ),
                  selected: isSelected,
                  onSelected: (_) => onSelectCategory(item.$1),
                  showCheckmark: false,
                  visualDensity: VisualDensity.compact,
                  backgroundColor: colorScheme.surface,
                  selectedColor: AppColors.primary.withValues(alpha: 0.14),
                  side: BorderSide(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.outline,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusPill),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: selected ? colorScheme.primary : colorScheme.surface,
      borderRadius: BorderRadius.circular(AppSizes.radiusPill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg,
            vertical: AppSizes.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusPill),
            border: Border.all(
              color: selected ? colorScheme.primary : colorScheme.outline,
            ),
          ),
          child: AppText(
            label,
            fontSize: AppSizes.fontSm,
            fontWeight: FontWeight.w600,
            color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
