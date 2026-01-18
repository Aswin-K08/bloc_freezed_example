import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DeleteProductUseCase {
  final ProductRepository repository;
  DeleteProductUseCase(this.repository);

  void execute(int id) {
    repository.deleteProduct(id);
  }
}
