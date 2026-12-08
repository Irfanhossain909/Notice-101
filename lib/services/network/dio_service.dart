import 'package:dio/dio.dart';
import 'package:notice_101/core/constants/api_constants.dart';
import 'package:notice_101/core/utils/app_logger.dart';
import 'package:notice_101/services/network/api_exceptions.dart';
import 'package:notice_101/services/network/interceptors/error_interceptor.dart';
import 'package:notice_101/services/network/interceptors/logging_interceptor.dart';
import 'package:notice_101/services/network/mock_notice_adapter.dart';

/// Centralized Dio HTTP service used by all repositories.
/// Never create separate [Dio] instances inside repositories or controllers.
class DioService {
  DioService({
    MockNoticeAdapter? mockAdapter,
    String? baseUrl,
  }) : mockAdapter = mockAdapter ?? MockNoticeAdapter() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: const {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.httpClientAdapter = this.mockAdapter;
    _dio.interceptors.addAll([
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);
  }

  late final Dio _dio;
  final MockNoticeAdapter mockAdapter;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _execute(
      () => _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _execute<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    } catch (e, st) {
      AppLogger.error(
        'Unexpected network error',
        tag: 'DIO',
        error: e,
        stackTrace: st,
      );
      throw ApiException(
        type: ApiExceptionType.unknown,
        userMessage: 'Something went wrong. Please try again.',
        debugMessage: e.toString(),
      );
    }
  }
}
