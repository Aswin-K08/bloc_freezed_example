part of 'carts_bloc.dart';

@freezed
sealed class CartsState with _$CartsState {
  const factory CartsState.initial() = _Initial;
  const factory CartsState.loading() = _Loading;
  const factory CartsState.success(List<CartEntity> carts) = _Success;
  const factory CartsState.error(String message) = _Error;
}
