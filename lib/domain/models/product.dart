class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String? discount;
  final List<String> images;
  final String categoryId;
  final String categoryName;
  final double rating;
  final int reviewCount;
  final List<String> colors;
  final List<String> sizes;
  final bool inStock;
  final int stockQuantity;
  final String brand;
  final Map<String, dynamic>? specifications;
  final DateTime createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    this.discount,
    required this.images,
    required this.categoryId,
    required this.categoryName,
    required this.rating,
    required this.reviewCount,
    required this.colors,
    required this.sizes,
    required this.inStock,
    required this.stockQuantity,
    required this.brand,
    this.specifications,
    required this.createdAt,
  });

  // Calculate discount percentage
  double get discountPercentage {
    if (originalPrice != null && originalPrice! > price) {
      return ((originalPrice! - price) / originalPrice!) * 100;
    }
    return 0.0;
  }

  // Check if product has discount
  bool get hasDiscount => discountPercentage > 0;

  // Get formatted discount text
  String get discountText =>
      hasDiscount ? '-${discountPercentage.toInt()}%' : '';

  // Copy with method for state management
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    String? discount,
    List<String>? images,
    String? categoryId,
    String? categoryName,
    double? rating,
    int? reviewCount,
    List<String>? colors,
    List<String>? sizes,
    bool? inStock,
    int? stockQuantity,
    String? brand,
    Map<String, dynamic>? specifications,
    DateTime? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      discount: discount ?? this.discount,
      images: images ?? this.images,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      colors: colors ?? this.colors,
      sizes: sizes ?? this.sizes,
      inStock: inStock ?? this.inStock,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      brand: brand ?? this.brand,
      specifications: specifications ?? this.specifications,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'discount': discount,
      'images': images,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'rating': rating,
      'reviewCount': reviewCount,
      'colors': colors,
      'sizes': sizes,
      'inStock': inStock,
      'stockQuantity': stockQuantity,
      'brand': brand,
      'specifications': specifications,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // JSON deserialization
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: json['originalPrice'] != null
          ? (json['originalPrice'] as num).toDouble()
          : null,
      discount: json['discount'] as String?,
      images: List<String>.from(json['images'] as List),
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      colors: List<String>.from(json['colors'] as List),
      sizes: List<String>.from(json['sizes'] as List),
      inStock: json['inStock'] as bool,
      stockQuantity: json['stockQuantity'] as int,
      brand: json['brand'] as String,
      specifications: json['specifications'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
