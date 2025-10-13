import 'package:eshop/data/response/cart_response.dart';
import 'package:eshop/data/response/get_cart_response.dart';
import 'package:eshop/domain/models/cart.dart';

extension CartResponseMapper on CartResponse {
  AddToCartResult toDomain() {
    return AddToCartResult(
      success: success,
      message: message,
      cart: cart?.toDomain(),
    );
  }
}

extension CartMapper on Cart {
  CartDomain toDomain() {
    return CartDomain(
      id: id,
      user: user,
      items: items.map((item) => item.toDomain()).toList(),
      totalItems: totalItems,
      totalAmount: totalAmount,
      status: status,
      createdAt: DateTime.tryParse(createdAt) ?? DateTime.now(),
      updatedAt: DateTime.tryParse(updatedAt) ?? DateTime.now(),
    );
  }
}

extension CartItemMapper on CartItem {
  CartItemDomain toDomain() {
    return CartItemDomain(
      id: id,
      productId: product.id,
      productTitle: product.title,
      productDescription: product.description,
      productPrice: product.price,
      productImage: product.coverImage,
      quantity: quantity,
      price: price,
      totalPrice: totalPrice,
    );
  }
}

extension GetCartResponseMapper on GetCartResponse {
  CartDomain toDomain() {
    return cart.toDomain();
  }
}
