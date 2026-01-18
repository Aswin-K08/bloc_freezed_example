part of 'users_list_bloc.dart';

@freezed
sealed class UserListState with _$UserListState {
  const factory UserListState.initial() = _Initial;
  const factory UserListState.loading() = _Loading;
  const factory UserListState.success(List<UserEntity> users) = _Success;
  const factory UserListState.error(String message) = _Error;
}
