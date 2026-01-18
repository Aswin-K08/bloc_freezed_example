import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:freezed_example/features/authentication/data/models/user_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final AuthRemoteDataSource _remoteDataSource;

  UserRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result> login(String username, String password) async {
    try {
      final userModel = await _remoteDataSource.login(username, password);
      return Result.success(userModel.toEntity());
    } catch (e) {
      return Result.failure(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Result> getUser(String userName) async {
    try {
      final userModel = await _remoteDataSource.getUser('2');
      return Result.success(userModel.toEntity());
    } catch (e) {
      return Result.failure(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Result> getAllUsers() async {
    try {
      final userModels = await _remoteDataSource.getUsers(10);
      final userEntities = userModels.map((model) => model.toEntity()).toList();
      return Result.success(userEntities);
    } catch (e) {
      return Result.failure(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Result> signUp(String username, String password) async {
    try {
      final userModel = await _remoteDataSource.signup(username, password);
      return Result.success(userModel.toEntity());
    } catch (e) {
      return Result.failure(NetworkFailure(e.toString()));
    }
  }
}
