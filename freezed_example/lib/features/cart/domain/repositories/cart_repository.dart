import 'package:freezed_example/core/imports/app_imports.dart';

abstract class CartRepository {
  Future<Result> getCart();
  Future<Result> addCart(ProductEntity product);
  Future<Result> removeCart(ProductEntity product);
}
