// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderResponse _$OrderResponseFromJson(Map<String, dynamic> json) =>
    OrderResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      order: Order.fromJson(json['order'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderResponseToJson(OrderResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'order': instance.order,
    };

Order _$OrderFromJson(Map<String, dynamic> json) => Order(
  orderNumber: json['orderNumber'] as String,
  user: OrderUser.fromJson(json['user'] as Map<String, dynamic>),
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  shippingAddress: OrderShippingAddress.fromJson(
    json['shippingAddress'] as Map<String, dynamic>,
  ),
  paymentMethod: json['paymentMethod'] as String,
  paymentStatus: json['paymentStatus'] as String,
  orderStatus: json['orderStatus'] as String,
  subtotal: (json['subtotal'] as num).toDouble(),
  shippingCost: (json['shippingCost'] as num).toDouble(),
  tax: (json['tax'] as num).toDouble(),
  total: (json['total'] as num).toDouble(),
  notes: json['notes'] as String,
  estimatedDelivery: json['estimatedDelivery'] as String,
  id: json['_id'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$OrderToJson(Order instance) => <String, dynamic>{
  'orderNumber': instance.orderNumber,
  'user': instance.user,
  'items': instance.items,
  'shippingAddress': instance.shippingAddress,
  'paymentMethod': instance.paymentMethod,
  'paymentStatus': instance.paymentStatus,
  'orderStatus': instance.orderStatus,
  'subtotal': instance.subtotal,
  'shippingCost': instance.shippingCost,
  'tax': instance.tax,
  'total': instance.total,
  'notes': instance.notes,
  'estimatedDelivery': instance.estimatedDelivery,
  '_id': instance.id,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

OrderUser _$OrderUserFromJson(Map<String, dynamic> json) => OrderUser(
  id: json['_id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$OrderUserToJson(OrderUser instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'email': instance.email,
};

OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => OrderItem(
  product: OrderProduct.fromJson(json['product'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
  price: (json['price'] as num).toDouble(),
  totalPrice: (json['totalPrice'] as num).toDouble(),
  productSnapshot: ProductSnapshot.fromJson(
    json['productSnapshot'] as Map<String, dynamic>,
  ),
  id: json['_id'] as String,
);

Map<String, dynamic> _$OrderItemToJson(OrderItem instance) => <String, dynamic>{
  'product': instance.product,
  'quantity': instance.quantity,
  'price': instance.price,
  'totalPrice': instance.totalPrice,
  'productSnapshot': instance.productSnapshot,
  '_id': instance.id,
};

OrderProduct _$OrderProductFromJson(Map<String, dynamic> json) => OrderProduct(
  id: json['_id'] as String,
  title: json['title'] as String,
  coverImage: json['coverImage'] as String,
);

Map<String, dynamic> _$OrderProductToJson(OrderProduct instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'coverImage': instance.coverImage,
    };

ProductSnapshot _$ProductSnapshotFromJson(Map<String, dynamic> json) =>
    ProductSnapshot(
      title: json['title'] as String,
      description: json['description'] as String,
      coverImage: json['coverImage'] as String,
      category: json['category'] as String,
    );

Map<String, dynamic> _$ProductSnapshotToJson(ProductSnapshot instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'coverImage': instance.coverImage,
      'category': instance.category,
    };

OrderShippingAddress _$OrderShippingAddressFromJson(
  Map<String, dynamic> json,
) => OrderShippingAddress(
  fullName: json['fullName'] as String,
  street: json['street'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String,
  country: json['country'] as String,
  phone: json['phone'] as String,
  id: json['_id'] as String,
);

Map<String, dynamic> _$OrderShippingAddressToJson(
  OrderShippingAddress instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'street': instance.street,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
  'country': instance.country,
  'phone': instance.phone,
  '_id': instance.id,
};
