import 'package:injectable/injectable.dart';
import 'package:freezed_example/core/imports/app_imports.dart';

@lazySingleton
class EnvironmentService {
  static BaseUrlEnum _environment = BaseUrlEnum.dev;

  static void setEnvironment(BaseUrlEnum env) => _environment = env;

  String get baseUrl => _environment.value;
}
