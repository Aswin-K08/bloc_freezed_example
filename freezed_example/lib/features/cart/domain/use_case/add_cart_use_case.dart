import 'package:freezed_example/core/imports/app_imports.dart';

import 'package:injectable/injectable.dart';

@lazySingleton
class AddCartUseCase {
  final CartRepository cartRepository;

  AddCartUseCase(this.cartRepository);

  Future<Result> execute(ProductEntity product) async {
    return await cartRepository.addCart(product);
  }
}
