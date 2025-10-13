import 'package:eshop/domain/models/product.dart';

class ProductFactory {
  static Product createSampleProduct({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    List<String>? images,
    String? categoryName,
    double? rating,
    int? reviewCount,
    List<String>? colors,
    List<String>? sizes,
    bool? inStock,
    int? stockQuantity,
    String? brand,
    Map<String, dynamic>? specifications,
  }) {
    return Product(
      id: id ?? '1',
      name: name ?? 'Premium Wireless Headphones',
      description:
          description ??
          'Experience crystal-clear audio with our premium wireless headphones. '
              'Featuring advanced noise cancellation technology, these headphones deliver '
              'exceptional sound quality for music, calls, and entertainment. '
              'With up to 30 hours of battery life and quick charge capability, '
              'they\'re perfect for long listening sessions. The comfortable over-ear '
              'design ensures hours of comfortable use, while the premium materials '
              'provide durability and style.',
      price: price ?? 199.99,
      originalPrice: originalPrice ?? 299.99,
      images:
          images ??
          [
            'https://images.unsplash.com/photo-1505751171710-1f6d0ace5a85?w=800&q=80',
            'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=800&q=80',
            'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=800&q=80',
            'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=800&q=80',
          ],
      categoryId: '1',
      categoryName: categoryName ?? 'Electronics',
      rating: rating ?? 4.5,
      reviewCount: reviewCount ?? 127,
      colors: colors ?? ['black', 'white', 'blue', 'red'],
      sizes: sizes ?? [], // Electronics don't usually have sizes
      inStock: inStock ?? true,
      stockQuantity: stockQuantity ?? 15,
      brand: brand ?? 'AudioTech',
      specifications:
          specifications ??
          {
            'Driver Size': '40mm',
            'Frequency Response': '20Hz - 20kHz',
            'Impedance': '32 Ohm',
            'Battery Life': '30 hours',
            'Charging Time': '2 hours',
            'Bluetooth Version': '5.0',
            'Weight': '250g',
            'Noise Cancellation': 'Active',
            'Water Resistance': 'IPX4',
            'Connectivity': 'Bluetooth, 3.5mm Jack',
          },
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  static Product createSampleClothing({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    List<String>? images,
    String? categoryName,
    double? rating,
    int? reviewCount,
    List<String>? colors,
    List<String>? sizes,
    bool? inStock,
    int? stockQuantity,
    String? brand,
    Map<String, dynamic>? specifications,
  }) {
    return Product(
      id: id ?? '2',
      name: name ?? 'Premium Cotton T-Shirt',
      description:
          description ??
          'Made from 100% organic cotton, this premium t-shirt offers unmatched '
              'comfort and style. The soft, breathable fabric is perfect for everyday wear, '
              'while the classic fit ensures a flattering silhouette. '
              'Pre-shrunk and colorfast, this shirt maintains its shape and color '
              'wash after wash. Available in multiple colors and sizes.',
      price: price ?? 29.99,
      originalPrice: originalPrice ?? 49.99,
      images:
          images ??
          [
            'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=800&q=80',
            'https://images.unsplash.com/photo-1503341338932-1e3e1dae74b5?w=800&q=80',
            'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=800&q=80',
            'https://images.unsplash.com/photo-1586790170083-2f9ceadc732d?w=800&q=80',
          ],
      categoryId: '2',
      categoryName: categoryName ?? 'Fashion',
      rating: rating ?? 4.2,
      reviewCount: reviewCount ?? 89,
      colors: colors ?? ['white', 'black', 'grey', 'navy', 'red'],
      sizes: sizes ?? ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
      inStock: inStock ?? true,
      stockQuantity: stockQuantity ?? 25,
      brand: brand ?? 'StyleCo',
      specifications:
          specifications ??
          {
            'Material': '100% Organic Cotton',
            'Fit': 'Regular',
            'Neckline': 'Crew Neck',
            'Sleeve Length': 'Short Sleeve',
            'Care Instructions': 'Machine wash cold',
            'Origin': 'Made in USA',
            'Weight': '150gsm',
            'Shrinkage': 'Pre-shrunk',
          },
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    );
  }

  static Product createSampleShoes({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    List<String>? images,
    String? categoryName,
    double? rating,
    int? reviewCount,
    List<String>? colors,
    List<String>? sizes,
    bool? inStock,
    int? stockQuantity,
    String? brand,
    Map<String, dynamic>? specifications,
  }) {
    return Product(
      id: id ?? '3',
      name: name ?? 'Running Shoes Pro',
      description:
          description ??
          'Engineered for performance, these running shoes feature advanced '
              'cushioning technology and breathable mesh upper for maximum comfort. '
              'The lightweight design and responsive midsole provide excellent '
              'energy return with every step. Perfect for daily training, '
              'long-distance running, or casual wear.',
      price: price ?? 129.99,
      originalPrice: originalPrice ?? 179.99,
      images:
          images ??
          [
            'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&q=80',
            'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800&q=80',
            'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&q=80',
            'https://images.unsplash.com/photo-1551107696-a4b0c5a0d9a2?w=800&q=80',
          ],
      categoryId: '2',
      categoryName: categoryName ?? 'Fashion',
      rating: rating ?? 4.7,
      reviewCount: reviewCount ?? 203,
      colors: colors ?? ['black', 'white', 'blue', 'grey'],
      sizes:
          sizes ??
          [
            '7',
            '7.5',
            '8',
            '8.5',
            '9',
            '9.5',
            '10',
            '10.5',
            '11',
            '11.5',
            '12',
          ],
      inStock: inStock ?? true,
      stockQuantity: stockQuantity ?? 18,
      brand: brand ?? 'RunFast',
      specifications:
          specifications ??
          {
            'Upper Material': 'Breathable Mesh',
            'Sole Material': 'Rubber',
            'Cushioning': 'Air Cushion',
            'Closure': 'Lace-up',
            'Heel Height': '1.2 inches',
            'Weight': '280g (Size 9)',
            'Purpose': 'Running, Training',
            'Arch Support': 'Medium',
          },
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    );
  }

  static List<Product> createSampleProducts() {
    return [
      createSampleProduct(),
      createSampleClothing(),
      createSampleShoes(),
      createSampleProduct(
        id: '4',
        name: 'Smart Watch Series X',
        price: 299.99,
        originalPrice: 399.99,
        brand: 'TechWear',
        rating: 4.3,
        reviewCount: 156,
        colors: ['black', 'silver', 'gold'],
        sizes: ['38mm', '42mm', '44mm'],
      ),
      createSampleClothing(
        id: '5',
        name: 'Denim Jacket',
        price: 79.99,
        originalPrice: 120.00,
        brand: 'DenimCo',
        rating: 4.1,
        reviewCount: 67,
        colors: ['blue', 'black', 'light blue'],
        sizes: ['XS', 'S', 'M', 'L', 'XL'],
      ),
    ];
  }
}
