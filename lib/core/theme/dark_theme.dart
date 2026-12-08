import 'package:flutter/material.dart';
import 'package:notice_101/core/constants/app_colors.dart';
import 'package:notice_101/core/constants/app_sizes.dart';

ThemeData buildDarkTheme() {
  const colorScheme = ColorScheme.dark(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.primarySoft,
    onSecondary: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkTextPrimary,
    error: AppColors.error,
    onError: Colors.white,
    outline: AppColors.darkBorder,
    surfaceContainerHighest: AppColors.darkSurfaceMuted,
  );

  return ThemeData(
    useMaterial3: true,
    splashFactory: InkRipple.splashFactory,
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppColors.darkBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.darkTextPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.darkTextPrimary,
        fontSize: AppSizes.fontXl,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.darkSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        side: const BorderSide(color: AppColors.darkBorder, width: 1),
      ),
    ),
    dividerColor: AppColors.darkBorder,
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        color: AppColors.darkTextPrimary,
        fontSize: AppSizes.fontXl,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: AppColors.darkTextPrimary,
        fontSize: AppSizes.fontLg,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: AppColors.darkTextPrimary,
        fontSize: AppSizes.fontMd,
        height: 1.45,
      ),
      bodySmall: TextStyle(
        color: AppColors.darkTextSecondary,
        fontSize: AppSizes.fontSm,
      ),
      labelMedium: TextStyle(
        color: AppColors.darkTextSecondary,
        fontSize: AppSizes.fontSm,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
