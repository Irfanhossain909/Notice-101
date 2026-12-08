import 'package:dio/dio.dart';
import 'package:notice_101/core/utils/app_logger.dart';

/// Centralized error interceptor for logging [DioException] diagnostics.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      'HTTP ${err.response?.statusCode ?? err.type.name} on '
      '${err.requestOptions.method} ${err.requestOptions.path}',
      tag: 'DIO',
      error: err.message,
    );
    super.onError(err, handler);
  }
}
