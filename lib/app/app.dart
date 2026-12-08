import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:notice_101/app/bindings/initial_binding.dart';
import 'package:notice_101/app/routes/app_pages.dart';
import 'package:notice_101/core/constants/app_strings.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/services/storage/local_storage_service.dart';

/// Root application widget configured with GetX, themes, localization, and ScreenUtil.
class Notice101App extends StatelessWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<LocalStorageService>();
    final initialLocale = storage.getLocaleCode() == 'bn'
        ? const Locale('bn', 'BD')
        : const Locale('en', 'US');
    final initialThemeMode = storage.getThemeMode() == 'dark'
        ? ThemeMode.dark
        : ThemeMode.light;

    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      builder: (_, _) => GetMaterialApp(
        title: 'Notice 101',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: initialThemeMode,
        translations: AppStrings(),
        locale: initialLocale,
        fallbackLocale: const Locale('en', 'US'),
        initialBinding: InitialBinding(),
        initialRoute: AppPages.initial,
        getPages: AppPages.pages,
      ),
    );
  }
}
