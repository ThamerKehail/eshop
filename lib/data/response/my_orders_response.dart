import 'package:json_annotation/json_annotation.dart';

part 'my_orders_response.g.dart';

@JsonSerializable()
class MyOrdersResponse {
  @JsonKey(name: 'success')
  final bool success;

  @JsonKey(name: 'orders')
  final List<MyOrder> orders;

  @JsonKey(name: 'pagination')
  final OrdersPagination pagination;

  MyOrdersResponse({
    required this.success,
    required this.orders,
    required this.pagination,
  });

  factory MyOrdersResponse.fromJson(Map<String, dynamic> json) =>
      _$MyOrdersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrdersResponseToJson(this);
}

@JsonSerializable()
class MyOrder {
  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'orderNumber')
  final String orderNumber;

  @JsonKey(name: 'user')
  final String user;

  @JsonKey(name: 'items')
  final List<MyOrderItem> items;

  @JsonKey(name: 'shippingAddress')
  final MyOrderShippingAddress shippingAddress;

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

  @JsonKey(name: 'createdAt')
  final String createdAt;

  @JsonKey(name: 'updatedAt')
  final String updatedAt;

  MyOrder({
    required this.id,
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
    required this.createdAt,
    required this.updatedAt,
  });

  factory MyOrder.fromJson(Map<String, dynamic> json) =>
      _$MyOrderFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrderToJson(this);
}

@JsonSerializable()
class MyOrderItem {
  @JsonKey(name: 'productSnapshot')
  final MyOrderProductSnapshot productSnapshot;

  @JsonKey(name: 'product')
  final MyOrderProduct product;

  @JsonKey(name: 'quantity')
  final int quantity;

  @JsonKey(name: 'price')
  final double price;

  @JsonKey(name: 'totalPrice')
  final double totalPrice;

  @JsonKey(name: '_id')
  final String id;

  MyOrderItem({
    required this.productSnapshot,
    required this.product,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    required this.id,
  });

  factory MyOrderItem.fromJson(Map<String, dynamic> json) =>
      _$MyOrderItemFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrderItemToJson(this);
}

@JsonSerializable()
class MyOrderProductSnapshot {
  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'description')
  final String description;

  @JsonKey(name: 'coverImage')
  final String coverImage;

  @JsonKey(name: 'category')
  final String category;

  MyOrderProductSnapshot({
    required this.title,
    required this.description,
    required this.coverImage,
    required this.category,
  });

  factory MyOrderProductSnapshot.fromJson(Map<String, dynamic> json) =>
      _$MyOrderProductSnapshotFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrderProductSnapshotToJson(this);
}

@JsonSerializable()
class MyOrderProduct {
  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'title')
  final String title;

  @JsonKey(name: 'coverImage')
  final String coverImage;

  MyOrderProduct({
    required this.id,
    required this.title,
    required this.coverImage,
  });

  factory MyOrderProduct.fromJson(Map<String, dynamic> json) =>
      _$MyOrderProductFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrderProductToJson(this);
}

@JsonSerializable()
class MyOrderShippingAddress {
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

  MyOrderShippingAddress({
    required this.fullName,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.phone,
    required this.id,
  });

  factory MyOrderShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$MyOrderShippingAddressFromJson(json);

  Map<String, dynamic> toJson() => _$MyOrderShippingAddressToJson(this);
}

@JsonSerializable()
class OrdersPagination {
  @JsonKey(name: 'currentPage')
  final int currentPage;

  @JsonKey(name: 'totalPages')
  final int totalPages;

  @JsonKey(name: 'totalOrders')
  final int totalOrders;

  @JsonKey(name: 'hasNext')
  final bool hasNext;

  @JsonKey(name: 'hasPrev')
  final bool hasPrev;

  OrdersPagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalOrders,
    required this.hasNext,
    required this.hasPrev,
  });

  factory OrdersPagination.fromJson(Map<String, dynamic> json) =>
      _$OrdersPaginationFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersPaginationToJson(this);
}
