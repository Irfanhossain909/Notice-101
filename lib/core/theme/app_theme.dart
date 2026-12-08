import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/dark_theme.dart';
import 'package:notice_101/core/theme/light_theme.dart';

/// Centralized theme entry point.
abstract final class AppTheme {
  static ThemeData get light => buildLightTheme();
  static ThemeData get dark => buildDarkTheme();
}
