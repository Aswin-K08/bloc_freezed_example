import 'package:freezed_example/core/imports/app_imports.dart';

class CartEntity {
  final int id;
  final int userId;
  final List<ProductEntity> product;

  const CartEntity({
    required this.id,
    required this.userId,
    required this.product,
  });
}
