import 'package:eshop/data/response/product_response.dart';
import 'package:eshop/domain/models/product.dart';

extension ProductMapper on ProductResponse {
  Product toDomain() {
    // Calculate original price if there's a discount
    double? originalPrice;
    if (discountPercent > 0) {
      originalPrice = price / (1 - (discountPercent / 100));
    }

    return Product(
      id: id,
      name: title,
      description: description,
      price: price,
      originalPrice: originalPrice,
      discount: discountPercent > 0 ? '-${discountPercent.toInt()}%' : null,
      images: [
        coverImage,
      ], // API returns single image, but our model expects list
      categoryId: categoryType.id.toString(),
      categoryName: categoryType.name,
      rating:
          4.0 +
          (id.hashCode % 10) / 10.0, // Generate rating from 4.0-4.9 based on ID
      reviewCount:
          50 + (id.hashCode % 200), // Generate review count from 50-250
      colors: _generateColors(), // Generate some colors based on category
      sizes: _generateSizes(), // Generate sizes based on category
      inStock: stock > 0,
      stockQuantity: stock,
      brand: _generateBrand(), // Generate brand based on category
      specifications: _generateSpecifications(),
      createdAt: DateTime.parse(createdAt),
    );
  }

  List<String> _generateColors() {
    // Generate colors based on category type
    switch (categoryType.name.toLowerCase()) {
      case 'fashion':
        return ['black', 'white', 'blue', 'red'];
      case 'electronics':
        return ['black', 'white', 'silver'];
      case 'beauty & health':
        return ['pink', 'white', 'gold'];
      default:
        return ['black', 'white'];
    }
  }

  List<String> _generateSizes() {
    // Generate sizes based on category type
    switch (categoryType.name.toLowerCase()) {
      case 'fashion':
        return ['XS', 'S', 'M', 'L', 'XL'];
      case 'beauty & health':
        return ['15ml', '30ml', '50ml'];
      default:
        return [];
    }
  }

  String _generateBrand() {
    // Generate brand based on category
    switch (categoryType.name.toLowerCase()) {
      case 'electronics':
        return 'TechPro';
      case 'fashion':
        return 'StyleMax';
      case 'beauty & health':
        return 'BeautyLux';
      case 'home & kitchen':
        return 'HomePlus';
      default:
        return 'Premium';
    }
  }

  Map<String, dynamic> _generateSpecifications() {
    // Generate basic specifications
    switch (categoryType.name.toLowerCase()) {
      case 'electronics':
        return {
          'Brand': _generateBrand(),
          'Warranty': '1 Year',
          'Power': 'USB-C',
          'Weight': '200g',
        };
      case 'fashion':
        return {
          'Material': '100% Cotton',
          'Fit': 'Regular',
          'Care': 'Machine Wash',
          'Origin': 'Made in USA',
        };
      case 'beauty & health':
        return {
          'Volume': '30ml',
          'Skin Type': 'All Types',
          'Application': 'Morning & Night',
          'Ingredients': 'Natural Extract',
        };
      default:
        return {
          'Brand': _generateBrand(),
          'Quality': 'Premium',
          'Origin': 'International',
        };
    }
  }
}
