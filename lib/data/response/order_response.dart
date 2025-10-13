import 'package:json_annotation/json_annotation.dart';

part 'order_response.g.dart';

@JsonSerializable()
class OrderResponse {
  @JsonKey(name: 'success')
  final bool success;

  @JsonKey(name: 'message')
  final String message;

  @JsonKey(name: 'order')
  final Order order;

  OrderResponse({
    required this.success,
    required this.message,
    required this.order,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OrderResponseToJson(this);
}

@JsonSerializable()
class Order {
  @JsonKey(name: 'orderNumber')
  final String orderNumber;

  @JsonKey(name: 'user')
  final OrderUser user;

  @JsonKey(name: 'items')
  final List<OrderItem> items;

  @JsonKey(name: 'shippingAddress')
  final OrderShippingAddress shippingAddress;

  @JsonKey(name: 'paymentMethod')
  final String paymentMethod;

  @JsonKey(name: 'paymentStatus')
  final String paymentStatus;

  @JsonKey(name: 'orderStatus')
  final String orderStatus;

  @JsonKey(name: 'subtotal')
  final double subtotal;

  @JsonKey(name: 'shippingCost')
  final double shippingCost;

  @JsonKey(name: 'tax')
  final double tax;

  @JsonKey(name: 'total')
  final double total;

  @JsonKey(name: 'notes')
  final String notes;

  @JsonKey(name: 'estimatedDelivery')
  final String estimatedDelivery;

  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'createdAt')
  final String createdAt;

  @JsonKey(name: 'updatedAt')
  final String updatedAt;

  Order({
    required this.orderNumber,
    required this.user,
    required this.items,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.subtotal,
    required this.shippingCost,
    required this.tax,
    required this.total,
    required this.notes,
    required this.estimatedDelivery,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  Map<String, dynamic> toJson() => _$OrderToJson(this);
}

@JsonSerializable()
class OrderUser {
  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'email')
  final String email;

  OrderUser({required this.id, required this.name, required this.email});

  factory OrderUser.fromJson(Map<String, dynamic> json) =>
      _$OrderUserFromJson(json);

  Map<String, dynamic> toJson() => _$OrderUserToJson(this);
}

@JsonSerializable()
class OrderItem {
  @JsonKey(name: 'product')
  final OrderProduct product;

  @JsonKey(name: 'quantity')
  final int quantity;

  @JsonKey(name: 'price')
  final double price;

  @JsonKey(name: 'totalPrice')
  final double totalPrice;

  @JsonKey(name: 'productSnapshot')
  final ProductSnapshot productSnapshot;

  @JsonKey(name: '_id')
  final String id;

  OrderItem({
    required this.product,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    required this.productSnapshot,
    required this.id,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemToJson(this);
}

@JsonSerializable()
class OrderProduct {
  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'coverImage')
  final String coverImage;

  OrderProduct({
    required this.id,
    required this.title,
    required this.coverImage,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) =>
      _$OrderProductFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductToJson(this);
}

@JsonSerializable()
class ProductSnapshot {
  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'description')
  final String description;

  @JsonKey(name: 'coverImage')
  final String coverImage;

  @JsonKey(name: 'category')
  final String category;

  ProductSnapshot({
    required this.title,
    required this.description,
    required this.coverImage,
    required this.category,
  });

  factory ProductSnapshot.fromJson(Map<String, dynamic> json) =>
      _$ProductSnapshotFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSnapshotToJson(this);
}

@JsonSerializable()
class OrderShippingAddress {
  @JsonKey(name: 'fullName')
  final String fullName;

  @JsonKey(name: 'street')
  final String street;

  @JsonKey(name: 'city')
  final String city;

  @JsonKey(name: 'state')
  final String state;

  @JsonKey(name: 'zipCode')
  final String zipCode;

  @JsonKey(name: 'country')
  final String country;

  @JsonKey(name: 'phone')
  final String phone;

  @JsonKey(name: '_id')
  final String id;

  OrderShippingAddress({
    required this.fullName,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.phone,
    required this.id,
  });

  factory OrderShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$OrderShippingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$OrderShippingAddressToJson(this);
}
