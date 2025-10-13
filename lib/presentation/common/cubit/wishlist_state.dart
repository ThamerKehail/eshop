part of 'wishlist_cubit.dart';

abstract class WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistLoaded extends WishlistState {
  final List<Product> wishlistProducts;
  final List<String> wishlistItems;

  WishlistLoaded(this.wishlistProducts)
    : wishlistItems = wishlistProducts.map((p) => p.id).toList();
}

class WishlistError extends WishlistState {
  final String message;

  WishlistError(this.message);
}
