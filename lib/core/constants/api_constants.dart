/// Centralized API configuration constants.
abstract final class ApiConstants {
  static const String baseUrl = 'https://mock.notice101.local/api/v1';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  /// Standard mock API response delay (~0.5s per Assessment Brief Page 3).
  static const Duration mockNormalDelay = Duration(milliseconds: 500);

  /// Explicit 5-second loading-state verification delay (Assessment Brief Page 2).
  static const Duration mockVerificationDelay = Duration(seconds: 5);
}
