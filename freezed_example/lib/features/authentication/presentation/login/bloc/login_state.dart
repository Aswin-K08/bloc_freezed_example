part of 'login_bloc.dart';

@freezed
sealed class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success({required UserEntity user}) = _Success;
  const factory LoginState.error({required String message}) = _Error;
}
