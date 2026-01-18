import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/product/data/models/product_model.dart';

class CartModel extends CartEntity {
  const CartModel({
    required super.id,
    required super.userId,
    required super.product,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      userId: json['userId'],
      product: (json['products'] as List)
          .map(
            (product) => ProductModel(
              id: product['productId'],
              title: product['title'] ?? '',
              description: product['description'] ?? '',
              price: product['price'] ?? 0.0,
              category: product['category'] ?? '',
              image: product['image'] ?? '',
              quantity: product['quantity'].toString(),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'products': product.map((p) => ProductModel(
        id: p.id,
        title: p.title,
        description: p.description,
        price: p.price,
        category: p.category,
        image: p.image,
        quantity: p.quantity ?? '1',
      ).toJson()).toList(),
    };
  }
}
