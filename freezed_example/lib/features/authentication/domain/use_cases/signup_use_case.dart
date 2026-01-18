import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SignupUseCase {
  final UserRepository userRepository;
  SignupUseCase({required this.userRepository});
  Future<Result> execute(String username, String password) {
    return userRepository.signUp(username, password);
  }
}
