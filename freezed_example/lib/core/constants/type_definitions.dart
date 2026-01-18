import 'package:freezed_example/core/imports/app_imports.dart';

typedef RequestConfig<T> = ({
  String endPoint,
  HttpMethod method,
  Object? requestBody,
  T Function(dynamic) fromJson,
});
