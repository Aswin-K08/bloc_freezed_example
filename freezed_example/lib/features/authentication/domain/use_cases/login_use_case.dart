import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUseCase {
  final UserRepository repository;

  LoginUseCase(this.repository);

  Future<Result> execute(String username, String password) {
    return repository.login(username, password);
  }
}
