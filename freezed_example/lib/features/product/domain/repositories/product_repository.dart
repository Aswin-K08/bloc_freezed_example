import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/product/data/models/product_model.dart';

abstract class ProductRepository {
  Future<Result> getProduct(int id);
  Future<Result> getAllProduct();
  Future<Result> addProduct(ProductModel product);
  Future<Result> updateProduct(ProductModel product);
  Future<Result> deleteProduct(int id);
}
