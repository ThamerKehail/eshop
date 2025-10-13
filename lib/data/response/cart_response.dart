class CartResponse {
  final bool success;
  final String message;
  final Cart? cart;

  CartResponse({required this.success, required this.message, this.cart});

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      cart: json['cart'] != null ? Cart.fromJson(json['cart']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'message': message, 'cart': cart?.toJson()};
  }
}

class Cart {
  final String id;
  final String user;
  final List<CartItem> items;
  final int totalItems;
  final double totalAmount;
  final String status;
  final String createdAt;
  final String updatedAt;

  Cart({
    required this.id,
    required this.user,
    required this.items,
    required this.totalItems,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['_id'] ?? '',
      user: json['user'] ?? '',
      items: (json['items'] as List? ?? [])
          .map((item) => CartItem.fromJson(item))
          .toList(),
      totalItems: json['totalItems'] ?? 0,
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'items': items.map((item) => item.toJson()).toList(),
      'totalItems': totalItems,
      'totalAmount': totalAmount,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class CartItem {
  final CartProduct product;
  final int quantity;
  final double price;
  final double totalPrice;
  final String id;

  CartItem({
    required this.product,
    required this.quantity,
    required this.price,
    required this.totalPrice,
    required this.id,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: CartProduct.fromJson(json['product'] ?? {}),
      quantity: json['quantity'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      id: json['_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'price': price,
      'totalPrice': totalPrice,
      '_id': id,
    };
  }
}

class CartProduct {
  final String id;
  final String title;
  final String description;
  final double price;
  final int stock;
  final bool isFeatured;
  final bool isOnSale;
  final int discountPercent;
  final String coverImage;
  final CategoryType? categoryType;
  final String createdAt;
  final String updatedAt;

  CartProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.stock,
    required this.isFeatured,
    required this.isOnSale,
    required this.discountPercent,
    required this.coverImage,
    this.categoryType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      id: json['_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      isFeatured: json['isFeatured'] ?? false,
      isOnSale: json['isOnSale'] ?? false,
      discountPercent: json['discountPercent'] ?? 0,
      coverImage: json['coverImage'] ?? '',
      categoryType: json['categoryType'] != null
          ? CategoryType.fromJson(json['categoryType'])
          : null,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'price': price,
      'stock': stock,
      'isFeatured': isFeatured,
      'isOnSale': isOnSale,
      'discountPercent': discountPercent,
      'coverImage': coverImage,
      'categoryType': categoryType?.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class CategoryType {
  final String id;
  final String name;
  final String description;

  CategoryType({
    required this.id,
    required this.name,
    required this.description,
  });

  factory CategoryType.fromJson(Map<String, dynamic> json) {
    return CategoryType(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'name': name, 'description': description};
  }
}
