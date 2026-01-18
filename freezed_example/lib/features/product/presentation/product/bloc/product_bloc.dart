import 'package:freezed_example/core/imports/app_imports.dart';

import 'package:injectable/injectable.dart';

part 'product_event.dart';
part 'product_state.dart';
part 'product_bloc.freezed.dart';

@Injectable()
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProductsUseCase;
  final GetSingleProductUseCase getSingleProductUseCase;

  ProductBloc({
    required this.getProductsUseCase,
    required this.getSingleProductUseCase,
  }) : super(const ProductState.initial()) {
    on<ProductEvent>((event, emit) async {
      await event.map(
        getProducts: (event) => _onGetProducts(event, emit),
        getSingleProduct: (event) => _onGetSingleProduct(event, emit),
      );
    });
  }

  Future<void> _onGetProducts(
    _GetProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductState.loading());
    final result = await getProductsUseCase.execute();
    result.when(
      failure: (failure) => emit(ProductState.error(message: failure.message)),
      success: (products) => emit(ProductState.success(products: products)),
    );
  }

  Future<void> _onGetSingleProduct(
    _GetSingleProduct event,
    Emitter<ProductState> emit,
  ) async {
    final result = await getSingleProductUseCase.execute(event.id);
    result.when(
      failure: (failure) => emit(ProductState.error(message: failure.message)),
      success: (products) => emit(ProductState.success(products: [products])),
    );
  }
}
