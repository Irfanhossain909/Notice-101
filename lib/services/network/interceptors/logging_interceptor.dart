import 'package:dio/dio.dart';
import 'package:notice_101/core/utils/app_logger.dart';

/// Development-mode interceptor that logs HTTP requests and responses.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.info(
      '--> ${options.method} ${options.path}'
      '${options.queryParameters.isNotEmpty ? ' ?${options.queryParameters}' : ''}',
      tag: 'DIO',
    );
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.success(
      '<-- ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}',
      tag: 'DIO',
    );
    super.onResponse(response, handler);
  }
}
