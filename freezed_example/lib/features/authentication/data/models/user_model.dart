import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:freezed_example/features/authentication/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String username,
    required String password,
    int? id,
    String? token,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    username: json['username']?.toString() ?? '',
    password: json['password']?.toString() ?? '',
    id: json['id'] is int
        ? json['id']
        : int.tryParse(json['id']?.toString() ?? '0'),
    token: json['token']?.toString(),
  );
}

extension UserModelX on UserModel {
  UserEntity toEntity() =>
      UserEntity(username: username, password: password, id: id, token: token);
}
