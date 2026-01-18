part of 'product_bloc.dart';

@freezed
sealed class ProductState with _$ProductState {
  const factory ProductState.initial() = _Initial;
  const factory ProductState.loading() = _Loading;
  const factory ProductState.success({required List<ProductEntity> products}) =
      _Success;
  const factory ProductState.error({required String message}) = _Error;
}
