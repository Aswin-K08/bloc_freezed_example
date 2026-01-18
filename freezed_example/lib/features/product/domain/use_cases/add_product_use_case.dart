import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/product/data/models/product_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddProductUseCase {
  final ProductRepository repository;
  AddProductUseCase(this.repository);
  Future<Result> execute(ProductModel product) async {
    return await repository.addProduct(product);
  }
}
