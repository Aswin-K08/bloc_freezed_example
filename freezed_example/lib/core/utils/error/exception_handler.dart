import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:dio/dio.dart';

class ExceptionHandler {
  static AppFailure mapErrorToFailure(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout => NetworkFailure(
        "Connection timeout",
      ),
      DioExceptionType.receiveTimeout => NetworkFailure("Receive timeout"),
      DioExceptionType.sendTimeout => NetworkFailure("Send timeout"),
      DioExceptionType.badResponse => ServerFailure('Failed to load'),
      DioExceptionType.cancel => NetworkFailure("Request cancelled"),
      _ => NetworkFailure("Network error: ${error.message}"),
    };
  }
}
