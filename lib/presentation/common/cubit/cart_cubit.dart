import 'package:bloc/bloc.dart';
import 'package:eshop/domain/models/cart.dart';
import 'package:eshop/domain/usecase/add_to_cart_usecase.dart';
import 'package:eshop/domain/usecase/update_cart_usecase.dart';
import 'package:eshop/domain/usecase/get_cart_usecase.dart';
import 'package:eshop/domain/usecase/remove_from_cart_usecase.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartUseCase updateCartUseCase;
  final GetCartUseCase getCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;

  CartCubit(
    this.addToCartUseCase,
    this.updateCartUseCase,
    this.getCartUseCase,
    this.removeFromCartUseCase,
  ) : super(CartInitial());

  Future<void> addToCart({
    required String productId,
    required int quantity,
  }) async {
    emit(CartLoading());

    final result = await addToCartUseCase(
      AddToCartParams(productId: productId, quantity: quantity),
    );

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (cartResult) => emit(CartAddedSuccess(cartResult)),
    );
  }

  Future<void> updateCart({
    required String productId,
    required int quantity,
  }) async {
    emit(CartLoading());

    final result = await updateCartUseCase(
      UpdateCartParams(productId: productId, quantity: quantity),
    );

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (cartResult) => emit(CartUpdatedSuccess(cartResult)),
    );
  }

  Future<void> getCart() async {
    emit(CartLoading());

    final result = await getCartUseCase(null);

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (cart) => emit(CartLoadedSuccess(cart)),
    );
  }

  Future<void> removeFromCart(String productId) async {
    emit(CartLoading());

    final result = await removeFromCartUseCase(productId);

    result.fold(
      (failure) => emit(CartError(failure.message)),
      (cartResult) => emit(CartRemovedSuccess(cartResult)),
    );
  }

  Future<void> updateCartWithAutoRemove({
    required String productId,
    required int quantity,
  }) async {
    if (quantity <= 0) {
      // If quantity is 0 or less, remove the item
      await removeFromCart(productId);
    } else {
      // Otherwise update the cart
      await updateCart(productId: productId, quantity: quantity);
    }
  }

  void resetState() {
    emit(CartInitial());
  }
}
