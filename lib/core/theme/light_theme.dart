import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';

ThemeData buildLightTheme() {
  const colorScheme = ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.primaryDark,
    onSecondary: Colors.white,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightTextPrimary,
    error: AppColors.error,
    onError: Colors.white,
    outline: AppColors.lightBorder,
    surfaceContainerHighest: AppColors.lightSurfaceMuted,
  );

  return ThemeData(
    useMaterial3: true,
    splashFactory: InkRipple.splashFactory,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppColors.lightBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBackground,
      foregroundColor: AppColors.lightTextPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: AppSizes.fontXl,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.lightSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        side: const BorderSide(color: AppColors.lightBorder, width: 1),
      ),
    ),
    dividerColor: AppColors.lightBorder,
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: AppSizes.fontXl,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: AppSizes.fontLg,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: AppColors.lightTextPrimary,
        fontSize: AppSizes.fontMd,
        height: 1.45,
      ),
      bodySmall: TextStyle(
        color: AppColors.lightTextSecondary,
        fontSize: AppSizes.fontSm,
      ),
      labelMedium: TextStyle(
        color: AppColors.lightTextSecondary,
        fontSize: AppSizes.fontSm,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
