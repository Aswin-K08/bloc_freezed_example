import 'package:freezed_example/core/imports/app_imports.dart';

abstract class UserRepository {
  Future<Result> login(String username, String password);
  Future<Result> getUser(String userName);
  Future<Result> getAllUsers();
  Future<Result> signUp(String username, String password);
}
