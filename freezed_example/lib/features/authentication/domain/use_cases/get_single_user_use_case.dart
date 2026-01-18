import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetSingleUserUseCase {
  final UserRepository repository;

  GetSingleUserUseCase(this.repository);

  Future<Result> execute(String userName) {
    return repository.getUser(userName);
  }
}
