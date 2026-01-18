import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/authentication/data/models/user_model.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String username, String password);
  Future<UserModel> signup(String username, String password);
  Future<List<UserModel>> getUsers(int limit);
  Future<UserModel> getUser(String userId);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiProvider _apiProvider;

  AuthRemoteDataSourceImpl(this._apiProvider);

  @override
  Future<UserModel> login(String username, String password) async {
    final loginRequest = {'username': username, 'password': password};
    final result = await _apiProvider.networkCall<UserModel>((
      endPoint: ApiEndpoint.login.path,
      method: HttpMethod.post,
      requestBody: loginRequest,
      fromJson: (data) => UserModel.fromJson(data),
    ));

    return result.when(
      success: (user) => user,
      failure: (failure) => throw Exception(failure.message),
    );
  }

  @override
  Future<UserModel> signup(String username, String password) async {
    final signupRequest = {'username': username, 'password': password};
    final result = await _apiProvider.networkCall<UserModel>((
      endPoint: ApiEndpoint.user.path,
      method: HttpMethod.post,
      requestBody: signupRequest,
      fromJson: (data) => UserModel.fromJson(data),
    ));

    return result.when(
      success: (user) => user,
      failure: (failure) => throw Exception(failure.message),
    );
  }

  @override
  Future<List<UserModel>> getUsers(int limit) async {
    final result = await _apiProvider.networkCall<List<UserModel>>((
      endPoint: '${ApiEndpoint.user.path}?limit=$limit',
      method: HttpMethod.get,
      requestBody: null,
      fromJson: (data) {
        if (data is! List) throw Exception("Invalid response format");
        return data.map((userData) => UserModel.fromJson(userData)).toList();
      },
    ));

    return result.when(
      success: (users) => users,
      failure: (failure) => throw Exception(failure.message),
    );
  }

  @override
  Future<UserModel> getUser(String userId) async {
    final result = await _apiProvider.networkCall<UserModel>((
      endPoint: '${ApiEndpoint.user.path}/$userId',
      method: HttpMethod.get,
      requestBody: null,
      fromJson: (data) => UserModel.fromJson(data),
    ));

    return result.when(
      success: (user) => user,
      failure: (failure) => throw Exception(failure.message),
    );
  }
}
