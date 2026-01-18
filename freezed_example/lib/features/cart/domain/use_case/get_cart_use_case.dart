import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCartUseCase {
  final CartRepository cartRepository;

  GetCartUseCase(this.cartRepository);

  Future<Result> execute() async {
    return await cartRepository.getCart();
  }
}
