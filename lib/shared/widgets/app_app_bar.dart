import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_sizes.dart';
import 'package:notice_101/shared/widgets/app_text.dart';

/// Reusable themed AppBar across the application.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.subtitle,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final Widget? subtitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      titleSpacing: AppSizes.lg,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (subtitle != null) ...[
            const SizedBox(width: AppSizes.sm),
            subtitle!,
          ],
        ],
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
