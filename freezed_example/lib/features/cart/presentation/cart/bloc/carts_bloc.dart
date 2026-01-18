import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';
part 'carts_event.dart';
part 'carts_state.dart';
part 'carts_bloc.freezed.dart';

@injectable
class CartsBloc extends Bloc<CartsEvent, CartsState> {
  final AddCartUseCase addCartUseCase;
  final GetCartUseCase getCartUseCase;
  List<CartEntity> _carts = [];

  CartsBloc({required this.addCartUseCase, required this.getCartUseCase})
    : super(const CartsState.initial()) {
    on<CartsEvent>((event, emit) async {
      await event.map(
        getCart: (event) => _getCart(event, emit),
        addCart: (event) => _addCart(event, emit),
      );
    });
  }

  Future<void> _getCart(CartsEvent event, Emitter<CartsState> emit) async {
    if (_carts.isNotEmpty) {
      emit(CartsState.success(_carts));
      return;
    }

    emit(const CartsState.loading());
    final result = await getCartUseCase.execute();
    result.when(
      failure: (failure) => emit(CartsState.error(failure.message)),
      success: (carts) {
        _carts = carts;
        emit(CartsState.success(carts));
      },
    );
  }

  FutureOr<void> _addCart(_AddCart event, Emitter<CartsState> emit) async {
    final optimisticCart = CartEntity(
      id: DateTime.now().millisecondsSinceEpoch,
      userId: 1,
      product: [event.product],
    );
    _carts = [..._carts, optimisticCart];
    emit(CartsState.success(_carts));
    final result = await addCartUseCase.execute(event.product);
    result.when(
      success: (_) {},
      failure: (failure) {
        _carts = _carts.where((cart) => cart.id != optimisticCart.id).toList();
        emit(CartsState.error(failure.message));
      },
    );
  }
}
