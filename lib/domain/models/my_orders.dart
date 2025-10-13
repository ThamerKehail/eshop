class MyOrdersDomain {
  final bool success;
  final List<OrderDomain> orders;
  final PaginationDomain pagination;

  MyOrdersDomain({
    required this.success,
    required this.orders,
    required this.pagination,
  });
}

class OrderDomain {
  final String id;
  final String orderNumber;
  final String user;
  final List<OrderItemDomain> items;
  final OrderShippingAddressDomain shippingAddress;
  final String paymentMethod;
  final String paymentStatus;
  final String orderStatus;
  final double subtotal;
  final double shippingCost;
  final double tax;
  final double total;
  final String notes;
  final String estimatedDelivery;
  final String createdAt;
  final String updatedAt;

  OrderDomain({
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
}

class OrderItemDomain {
  final OrderProductSnapshotDomain productSnapshot;
  final OrderProductDomain product;
  final int quantity;
  final double price;
  final double totalPrice;
  final String id;

  OrderItemDomain({
    required this.productSnapshot,
    required this.product,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    required this.id,
  });
}

class OrderProductSnapshotDomain {
  final String title;
  final String description;
  final String coverImage;
  final String category;

  OrderProductSnapshotDomain({
    required this.title,
    required this.description,
    required this.coverImage,
    required this.category,
  });
}

class OrderProductDomain {
  final String id;
  final String title;
  final String coverImage;

  OrderProductDomain({
    required this.id,
    required this.title,
    required this.coverImage,
  });
}

class OrderShippingAddressDomain {
  final String fullName;
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String phone;
  final String id;

  OrderShippingAddressDomain({
    required this.fullName,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.phone,
    required this.id,
  });
}

class PaginationDomain {
  final int currentPage;
  final int totalPages;
  final int totalOrders;
  final bool hasNext;
  final bool hasPrev;

  PaginationDomain({
    required this.currentPage,
    required this.totalPages,
    required this.totalOrders,
    required this.hasNext,
    required this.hasPrev,
  });
}
