class UserEntity {
  final String username;
  final String password;
  int? id;
  String? token;
  UserEntity({
    required this.username,
    required this.password,
    this.id,
    this.token,
  });
}
