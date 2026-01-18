part of 'login_bloc.dart';

@freezed
abstract class LoginEvent with _$LoginEvent {
  const factory LoginEvent.loginUser({
    required String username,
    required String password,
  }) = _LoginUser;

  const factory LoginEvent.logout() = _Logout;

  const factory LoginEvent.statusChecked() = _StatusChecked;
  const factory LoginEvent.signUp({
    required String username,
    required String password,
  }) = _SignUp;
}
