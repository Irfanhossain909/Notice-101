import 'package:flutter/material.dart';

/// Centralized color palette following the Assessment Brief design direction:
/// Calm, Clear, Minimal, and Scannable.
abstract final class AppColors {
  // Brand & Semantic Palette (Exact values from Assessment Brief)
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFFE6F6FA);
  static const Color primarySoft = Color(0xFFD0EEF5);
  static const Color primaryDark = Color(0xFF0E7490);

  // Light Mode Surfaces & Text
  static const Color lightBackground = Color(0xFFE6F6FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF4FAFC);
  static const Color lightBorder = Color(0xFFD6E9EF);
  static const Color lightTextPrimary = Color(0xFF0F2530);
  static const Color lightTextSecondary = Color(0xFF526B78);
  static const Color lightTextMuted = Color(0xFF7B93A0);

  // Dark Mode Surfaces & Text (preserving calm teal direction)
  static const Color darkBackground = Color(0xFF0B161C);
  static const Color darkSurface = Color(0xFF13232C);
  static const Color darkSurfaceMuted = Color(0xFF182C37);
  static const Color darkBorder = Color(0xFF233B47);
  static const Color darkTextPrimary = Color(0xFFE6F6FA);
  static const Color darkTextSecondary = Color(0xFF9FB8C4);
  static const Color darkTextMuted = Color(0xFF6F8B98);

  // Semantic & Status Colors
  static const Color error = Color(0xFFE5484D);
  static const Color errorSoftLight = Color(0xFFFCE8E8);
  static const Color errorSoftDark = Color(0xFF3A1D20);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);

  // Snackbar
  static const Color snackbarBackground = Color(0xFF1A2830);
  static const Color snackbarAction = Color(0xFF38BDF8);

  // Shimmer
  static const Color shimmerBaseLight = Color(0xFFE0ECF0);
  static const Color shimmerHighlightLight = Color(0xFFF3F9FB);
  static const Color shimmerBaseDark = Color(0xFF1B2E38);
  static const Color shimmerHighlightDark = Color(0xFF243B47);
}
