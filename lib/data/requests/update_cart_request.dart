class UpdateCartRequest {
  final String productId;
  final String quantity;

  UpdateCartRequest({required this.productId, required this.quantity});

  Map<String, dynamic> toJson() {
    return {'productId': productId, 'quantity': quantity};
  }
}
