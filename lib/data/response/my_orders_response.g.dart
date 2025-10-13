// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_orders_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyOrdersResponse _$MyOrdersResponseFromJson(Map<String, dynamic> json) =>
    MyOrdersResponse(
      success: json['success'] as bool,
      orders: (json['orders'] as List<dynamic>)
          .map((e) => MyOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: OrdersPagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$MyOrdersResponseToJson(MyOrdersResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'orders': instance.orders,
      'pagination': instance.pagination,
    };

MyOrder _$MyOrderFromJson(Map<String, dynamic> json) => MyOrder(
  id: json['_id'] as String,
  orderNumber: json['orderNumber'] as String,
  user: json['user'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => MyOrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  shippingAddress: MyOrderShippingAddress.fromJson(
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
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$MyOrderToJson(MyOrder instance) => <String, dynamic>{
  '_id': instance.id,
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
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

MyOrderItem _$MyOrderItemFromJson(Map<String, dynamic> json) => MyOrderItem(
  productSnapshot: MyOrderProductSnapshot.fromJson(
    json['productSnapshot'] as Map<String, dynamic>,
  ),
  product: MyOrderProduct.fromJson(json['product'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
  price: (json['price'] as num).toDouble(),
  totalPrice: (json['totalPrice'] as num).toDouble(),
  id: json['_id'] as String,
);

Map<String, dynamic> _$MyOrderItemToJson(MyOrderItem instance) =>
    <String, dynamic>{
      'productSnapshot': instance.productSnapshot,
      'product': instance.product,
      'quantity': instance.quantity,
      'price': instance.price,
      'totalPrice': instance.totalPrice,
      '_id': instance.id,
    };

MyOrderProductSnapshot _$MyOrderProductSnapshotFromJson(
  Map<String, dynamic> json,
) => MyOrderProductSnapshot(
  title: json['title'] as String,
  description: json['description'] as String,
  coverImage: json['coverImage'] as String,
  category: json['category'] as String,
);

Map<String, dynamic> _$MyOrderProductSnapshotToJson(
  MyOrderProductSnapshot instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'coverImage': instance.coverImage,
  'category': instance.category,
};

MyOrderProduct _$MyOrderProductFromJson(Map<String, dynamic> json) =>
    MyOrderProduct(
      id: json['_id'] as String,
      title: json['title'] as String,
      coverImage: json['coverImage'] as String,
    );

Map<String, dynamic> _$MyOrderProductToJson(MyOrderProduct instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'coverImage': instance.coverImage,
    };

MyOrderShippingAddress _$MyOrderShippingAddressFromJson(
  Map<String, dynamic> json,
) => MyOrderShippingAddress(
  fullName: json['fullName'] as String,
  street: json['street'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String,
  country: json['country'] as String,
  phone: json['phone'] as String,
  id: json['_id'] as String,
);

Map<String, dynamic> _$MyOrderShippingAddressToJson(
  MyOrderShippingAddress instance,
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

OrdersPagination _$OrdersPaginationFromJson(Map<String, dynamic> json) =>
    OrdersPagination(
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      totalOrders: (json['totalOrders'] as num).toInt(),
      hasNext: json['hasNext'] as bool,
      hasPrev: json['hasPrev'] as bool,
    );

Map<String, dynamic> _$OrdersPaginationToJson(OrdersPagination instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'totalOrders': instance.totalOrders,
      'hasNext': instance.hasNext,
      'hasPrev': instance.hasPrev,
    };
