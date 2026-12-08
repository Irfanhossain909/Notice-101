import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:notice_101/core/constants/app_strings.dart';

enum ApiExceptionType {
  noInternet,
  timeout,
  server,
  badResponse,
  cancelled,
  badCertificate,
  unknown,
}

/// Application-level exception mapped from [DioException] or parsing errors.
/// Never exposes raw technical exception messages to end users.
class ApiException implements Exception {
  const ApiException({
    required this.type,
    required this.userMessage,
    this.statusCode,
    this.debugMessage,
  });

  final ApiExceptionType type;
  final String userMessage;
  final int? statusCode;
  final String? debugMessage;

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ApiException(
          type: ApiExceptionType.timeout,
          userMessage: AppStrings.requestTimeout.tr,
          debugMessage: error.message,
        );
      case DioExceptionType.connectionError:
        return ApiException(
          type: ApiExceptionType.noInternet,
          userMessage: AppStrings.noInternet.tr,
          debugMessage: error.message,
        );
      case DioExceptionType.cancel:
        return ApiException(
          type: ApiExceptionType.cancelled,
          userMessage: AppStrings.loadErrorSubtitle.tr,
          debugMessage: error.message,
        );
      case DioExceptionType.badCertificate:
        return ApiException(
          type: ApiExceptionType.badCertificate,
          userMessage: AppStrings.serverError.tr,
          debugMessage: error.message,
        );
      case DioExceptionType.badResponse:
        final status = error.response?.statusCode;
        final isServer = status != null && status >= 500;
        return ApiException(
          type: isServer ? ApiExceptionType.server : ApiExceptionType.badResponse,
          statusCode: status,
          userMessage:
              isServer ? AppStrings.serverError.tr : AppStrings.invalidResponse.tr,
          debugMessage: 'HTTP $status: ${error.response?.data ?? error.message}',
        );
      case DioExceptionType.unknown:
        return ApiException(
          type: ApiExceptionType.unknown,
          userMessage: AppStrings.loadErrorSubtitle.tr,
          debugMessage: error.message,
        );
    }
  }

  @override
  String toString() =>
      'ApiException(type: $type, statusCode: $statusCode, debug: $debugMessage)';
}
