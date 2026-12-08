import 'package:get/get.dart';
import 'package:notice_101/app/routes/app_routes.dart';
import 'package:notice_101/features/notices/bindings/notice_binding.dart';
import 'package:notice_101/features/notices/views/notice_view.dart';

/// Centralized GetPage manifest.
abstract final class AppPages {
  static const String initial = AppRoutes.notices;

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.notices,
      page: () => const NoticeView(),
      binding: NoticeBinding(),
    ),
  ];
}
