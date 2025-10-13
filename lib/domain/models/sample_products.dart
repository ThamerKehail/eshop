import 'package:eshop/domain/models/product.dart';

/// Helper class to create sample products for testing wishlist functionality
class SampleProducts {
  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        name: 'Wireless Headphones',
        description: 'High-quality wireless headphones with noise cancellation',
        price: 199.99,
        originalPrice: 249.99,
        discount: '-20%',
        images: [
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
        ],
        categoryId: 'electronics',
        categoryName: 'Electronics',
        rating: 4.5,
        reviewCount: 120,
        colors: ['Black', 'White', 'Silver'],
        sizes: ['One Size'],
        inStock: true,
        stockQuantity: 50,
        brand: 'TechSound',
        specifications: {
          'battery_life': '30 hours',
          'wireless': true,
          'noise_cancelling': true,
        },
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Advanced smartwatch with health monitoring features',
        price: 299.99,
        originalPrice: 399.99,
        discount: '-25%',
        images: [
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
        ],
        categoryId: 'wearables',
        categoryName: 'Wearables',
        rating: 4.7,
        reviewCount: 85,
        colors: ['Black', 'Silver', 'Gold'],
        sizes: ['38mm', '42mm'],
        inStock: true,
        stockQuantity: 30,
        brand: 'SmartTech',
        specifications: {
          'battery_life': '18 hours',
          'water_resistant': true,
          'gps': true,
        },
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Product(
        id: '3',
        name: 'Laptop Backpack',
        description: 'Professional laptop backpack with multiple compartments',
        price: 79.99,
        images: [
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
        ],
        categoryId: 'bags',
        categoryName: 'Bags & Accessories',
        rating: 4.3,
        reviewCount: 200,
        colors: ['Black', 'Grey', 'Navy'],
        sizes: ['One Size'],
        inStock: true,
        stockQuantity: 75,
        brand: 'TravelPro',
        specifications: {
          'capacity': '25L',
          'laptop_compartment': true,
          'water_resistant': true,
        },
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      Product(
        id: '4',
        name: 'Running Shoes',
        description: 'Comfortable running shoes with advanced cushioning',
        price: 129.99,
        originalPrice: 159.99,
        discount: '-19%',
        images: [
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
        ],
        categoryId: 'footwear',
        categoryName: 'Footwear',
        rating: 4.6,
        reviewCount: 150,
        colors: ['White', 'Black', 'Blue', 'Red'],
        sizes: ['7', '8', '9', '10', '11', '12'],
        inStock: true,
        stockQuantity: 40,
        brand: 'RunFast',
        specifications: {
          'cushioning': 'Advanced',
          'breathable': true,
          'lightweight': true,
        },
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      Product(
        id: '5',
        name: 'Smartphone Case',
        description: 'Protective case for smartphones with shock absorption',
        price: 24.99,
        images: [
          'https://images.unsplash.com/photo-1601944179066-29786cb9d32a?w=400',
        ],
        categoryId: 'accessories',
        categoryName: 'Phone Accessories',
        rating: 4.2,
        reviewCount: 300,
        colors: ['Clear', 'Black', 'Blue', 'Pink'],
        sizes: ['iPhone 15', 'iPhone 15 Pro', 'Samsung Galaxy S24'],
        inStock: true,
        stockQuantity: 100,
        brand: 'ProtectPlus',
        specifications: {
          'material': 'TPU',
          'shock_absorption': true,
          'wireless_charging_compatible': true,
        },
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }

  static Product getProductById(String id) {
    return getSampleProducts().firstWhere(
      (product) => product.id == id,
      orElse: () => getSampleProducts().first,
    );
  }
}
