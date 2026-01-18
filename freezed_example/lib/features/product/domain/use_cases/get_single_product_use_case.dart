import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetSingleProductUseCase {
  final ProductRepository repository;

  GetSingleProductUseCase(this.repository);

  Future<Result> execute(int productId) async {
    return repository.getProduct(productId);
  }
}
