class RemoveFromCartRequest {
  final String productId;

  RemoveFromCartRequest({required this.productId});

  Map<String, dynamic> toJson() {
    return {'productId': productId};
  }
}
