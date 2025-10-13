import 'package:eshop/data/response/my_orders_response.dart';
import 'package:eshop/domain/models/my_orders.dart';

extension MyOrdersResponseMapper on MyOrdersResponse {
  MyOrdersDomain toDomain() {
    return MyOrdersDomain(
      success: success,
      orders: orders.map((order) => order.toDomain()).toList(),
      pagination: pagination.toDomain(),
    );
  }
}

extension MyOrderMapper on MyOrder {
  OrderDomain toDomain() {
    return OrderDomain(
      id: id,
      orderNumber: orderNumber,
      user: user,
      items: items.map((item) => item.toDomain()).toList(),
      shippingAddress: shippingAddress.toDomain(),
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus,
      orderStatus: orderStatus,
      subtotal: subtotal,
      shippingCost: shippingCost,
      tax: tax,
      total: total,
      notes: notes,
      estimatedDelivery: estimatedDelivery,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension MyOrderItemMapper on MyOrderItem {
  OrderItemDomain toDomain() {
    return OrderItemDomain(
      productSnapshot: productSnapshot.toDomain(),
      product: product.toDomain(),
      quantity: quantity,
      price: price,
      totalPrice: totalPrice,
      id: id,
    );
  }
}

extension MyOrderProductSnapshotMapper on MyOrderProductSnapshot {
  OrderProductSnapshotDomain toDomain() {
    return OrderProductSnapshotDomain(
      title: title,
      description: description,
      coverImage: coverImage,
      category: category,
    );
  }
}

extension MyOrderProductMapper on MyOrderProduct {
  OrderProductDomain toDomain() {
    return OrderProductDomain(id: id, title: title, coverImage: coverImage);
  }
}

extension MyOrderShippingAddressMapper on MyOrderShippingAddress {
  OrderShippingAddressDomain toDomain() {
    return OrderShippingAddressDomain(
      fullName: fullName,
      street: street,
      city: city,
      state: state,
      zipCode: zipCode,
      country: country,
      phone: phone,
      id: id,
    );
  }
}

extension OrdersPaginationMapper on OrdersPagination {
  PaginationDomain toDomain() {
    return PaginationDomain(
      currentPage: currentPage,
      totalPages: totalPages,
      totalOrders: totalOrders,
      hasNext: hasNext,
      hasPrev: hasPrev,
    );
  }
}
