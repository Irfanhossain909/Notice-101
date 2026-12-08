import 'package:flutter/foundation.dart';

/// Structured debug logger following the project's observability standard.
abstract final class AppLogger {
  static const String _reset = '\x1B[0m';
  static const String _cyan = '\x1B[36m';
  static const String _green = '\x1B[32m';
  static const String _yellow = '\x1B[33m';
  static const String _red = '\x1B[31m';

  static void info(String message, {String tag = 'APP'}) {
    if (!kDebugMode) return;
    debugPrint('$_cyan[$tag] INFO: $message$_reset');
  }

  static void success(String message, {String tag = 'APP'}) {
    if (!kDebugMode) return;
    debugPrint('$_green[$tag] SUCCESS: $message$_reset');
  }

  static void warning(String message, {String tag = 'APP'}) {
    if (!kDebugMode) return;
    debugPrint('$_yellow[$tag] WARN: $message$_reset');
  }

  static void error(
    String message, {
    String tag = 'APP',
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;
    debugPrint('$_red[$tag] ERROR: $message${error != null ? ' | $error' : ''}$_reset');
    if (stackTrace != null) {
      debugPrint('$_red$stackTrace$_reset');
    }
  }
}
