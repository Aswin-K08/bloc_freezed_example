import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiProvider {
  final Dio _dio;

  ApiProvider(this._dio);
  Future<Result<T>> networkCall<T>(RequestConfig<T> config) async {
    try {
      final response = await switch (config.method) {
        HttpMethod.get => _dio.get(config.endPoint),
        HttpMethod.post => _dio.post(config.endPoint, data: config.requestBody),
        HttpMethod.put => _dio.put(config.endPoint, data: config.requestBody),
        HttpMethod.delete => _dio.delete(
          config.endPoint,
          data: config.requestBody,
        ),
      };
      printM("Response: ${response.data}");
      return Result.success(config.fromJson(response.data));
    } on DioException catch (e) {
      return Result.failure(ExceptionHandler.mapErrorToFailure(e));
    } catch (e) {
      return Result.failure(NetworkFailure("Network Error: ${e.toString()}"));
    }
  }
}
