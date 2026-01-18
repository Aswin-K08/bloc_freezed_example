part of 'carts_bloc.dart';

@freezed
abstract class CartsEvent with _$CartsEvent {
  const factory CartsEvent.getCart() = _GetCart;
  const factory CartsEvent.addCart({required ProductEntity product}) = _AddCart;
}
