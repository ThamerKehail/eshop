import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/domain/models/product.dart';

part 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final AppPrefs _appPrefs;

  WishlistCubit(this._appPrefs) : super(WishlistInitial()) {
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    try {
      final wishlistProducts = await _appPrefs.getWishlistProducts();
      emit(WishlistLoaded(wishlistProducts));
    } catch (e) {
      emit(WishlistError('Failed to load wishlist: $e'));
    }
  }

  Future<void> toggleWishlist(Product product) async {
    try {
      final currentState = state;
      if (currentState is WishlistLoaded) {
        final currentProducts = List<Product>.from(
          currentState.wishlistProducts,
        );

        if (currentProducts.any((p) => p.id == product.id)) {
          await _appPrefs.removeFromWishlist(product.id);
          currentProducts.removeWhere((p) => p.id == product.id);
        } else {
          await _appPrefs.addToWishlist(product);
          currentProducts.add(product);
        }

        emit(WishlistLoaded(currentProducts));
      }
    } catch (e) {
      emit(WishlistError('Failed to toggle wishlist: $e'));
    }
  }

  Future<void> addToWishlist(Product product) async {
    try {
      await _appPrefs.addToWishlist(product);
      final wishlistProducts = await _appPrefs.getWishlistProducts();
      emit(WishlistLoaded(wishlistProducts));
    } catch (e) {
      emit(WishlistError('Failed to add to wishlist: $e'));
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    try {
      await _appPrefs.removeFromWishlist(productId);
      final wishlistProducts = await _appPrefs.getWishlistProducts();
      emit(WishlistLoaded(wishlistProducts));
    } catch (e) {
      emit(WishlistError('Failed to remove from wishlist: $e'));
    }
  }

  Future<void> clearWishlist() async {
    try {
      await _appPrefs.clearWishlist();
      emit(WishlistLoaded([]));
    } catch (e) {
      emit(WishlistError('Failed to clear wishlist: $e'));
    }
  }

  bool isInWishlist(String productId) {
    final currentState = state;
    if (currentState is WishlistLoaded) {
      return currentState.wishlistItems.contains(productId);
    }
    return false;
  }

  List<Product> get wishlistProducts {
    final currentState = state;
    if (currentState is WishlistLoaded) {
      return currentState.wishlistProducts;
    }
    return [];
  }
}
