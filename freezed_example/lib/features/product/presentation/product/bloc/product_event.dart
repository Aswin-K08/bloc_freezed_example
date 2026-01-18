part of 'product_bloc.dart';

@freezed
abstract class ProductEvent with _$ProductEvent {
  const factory ProductEvent.getProducts() = _GetProducts;
  const factory ProductEvent.getSingleProduct(int id) = _GetSingleProduct;
}
