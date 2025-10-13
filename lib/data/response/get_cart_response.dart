import 'package:eshop/data/response/cart_response.dart';

class GetCartResponse {
  final bool success;
  final Cart cart;

  GetCartResponse({required this.success, required this.cart});

  factory GetCartResponse.fromJson(Map<String, dynamic> json) {
    return GetCartResponse(
      success: json['success'] ?? false,
      cart: Cart.fromJson(json['cart'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'cart': cart.toJson()};
  }
}
