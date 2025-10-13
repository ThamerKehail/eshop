class CartDomain {
  final String id;
  final String user;
  final List<CartItemDomain> items;
  final int totalItems;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  CartDomain({
    required this.id,
    required this.user,
    required this.items,
    required this.totalItems,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}

class CartItemDomain {
  final String id;
  final String productId;
  final String productTitle;
  final String productDescription;
  final double productPrice;
  final String productImage;
  final int quantity;
  final double price;
  final double totalPrice;

  CartItemDomain({
    required this.id,
    required this.productId,
    required this.productTitle,
    required this.productDescription,
    required this.productPrice,
    required this.productImage,
    required this.quantity,
    required this.price,
    required this.totalPrice,
  });
}

class AddToCartResult {
  final bool success;
  final String message;
  final CartDomain? cart;

  AddToCartResult({required this.success, required this.message, this.cart});
}
