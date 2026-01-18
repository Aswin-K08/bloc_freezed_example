import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/cart/data/models/cart_model.dart';
import 'package:freezed_example/features/product/data/models/product_model.dart';
import 'package:injectable/injectable.dart';

List<CartEntity> _processCartData(List<dynamic> data) {
  return data
      .map((item) => CartModel.fromJson(item as Map<String, dynamic>))
      .toList();
}

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final ApiProvider _apiProvider;

  CartRepositoryImpl(this._apiProvider);
  @override
  Future<Result> getCart() async {
    final result = await _apiProvider.networkCall<List<dynamic>>((
      method: HttpMethod.get,
      requestBody: null,
      endPoint: '/carts',
      fromJson: (data) {
        if (data is! List) throw Exception("Invalid response format");
        return data;
      },
    ));

    return result.when(
      success: (rawData) async {
        final processedCarts = await compute(_processCartData, rawData);
        return Result.success(processedCarts);
      },
      failure: (failure) => Result.failure(failure),
    );
  }

  @override
  Future<Result> addCart(ProductEntity product) async {
    final productModel = ProductModel(
      id: product.id,
      title: product.title,
      description: product.description,
      price: product.price,
      category: product.category,
      image: product.image,
      quantity: product.quantity,
    );
    final cartModel = CartModel(id: 0, userId: 1, product: [productModel]);
    return _apiProvider.networkCall<void>((
      method: HttpMethod.post,
      endPoint: ApiEndpoint.cart.path,
      requestBody: cartModel.toJson(),
      fromJson: (_) {},
    ));
  }

  @override
  Future<Result> removeCart(ProductEntity product) {
    throw UnimplementedError();
  }
}
