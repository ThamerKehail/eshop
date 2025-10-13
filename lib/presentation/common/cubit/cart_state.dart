part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartAddedSuccess extends CartState {
  final AddToCartResult result;

  CartAddedSuccess(this.result);
}

class CartUpdatedSuccess extends CartState {
  final AddToCartResult result;

  CartUpdatedSuccess(this.result);
}

class CartLoadedSuccess extends CartState {
  final CartDomain cart;

  CartLoadedSuccess(this.cart);
}

class CartRemovedSuccess extends CartState {
  final AddToCartResult result;

  CartRemovedSuccess(this.result);
}

class CartError extends CartState {
  final String message;

  CartError(this.message);
}
