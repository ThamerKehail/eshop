class AddToCartRequest {
  final String productId;
  final String quantity;

  AddToCartRequest({required this.productId, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'productId': productId, 'quantity': quantity};
  }
}
