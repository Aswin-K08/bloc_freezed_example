import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/features/product/data/models/product_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final ApiProvider _apiProvider;
  static const _endpoint = '/products';
  ProductRepositoryImpl(this._apiProvider);

  Future<Result> _call<T>(RequestConfig<T> config) =>
      _apiProvider.networkCall(config);

  @override
  Future<Result> getAllProduct() => _call((
    method: HttpMethod.get,
    requestBody: null,
    endPoint: _endpoint,
    fromJson: (data) => (data as List)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList(),
  ));

  @override
  Future<Result> getProduct(int id) => _call((
    method: HttpMethod.get,
    requestBody: null,
    endPoint: '$_endpoint/$id',
    fromJson: (data) => ProductModel.fromJson(data as Map<String, dynamic>),
  ));

  @override
  Future<Result> addProduct(ProductModel product) => _call((
    method: HttpMethod.post,
    requestBody: product.toJson(),
    endPoint: _endpoint,
    fromJson: (_) {},
  ));

  @override
  Future<Result> updateProduct(ProductEntity product) {
    throw UnimplementedError();
  }

  @override
  Future<Result> deleteProduct(int id) {
    throw UnimplementedError();
  }
}
