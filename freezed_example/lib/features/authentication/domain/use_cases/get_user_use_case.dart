import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetUserUseCase {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  Future<Result> execute() {
    return repository.getAllUsers();
  }
}
