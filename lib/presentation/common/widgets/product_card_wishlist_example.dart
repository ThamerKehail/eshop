import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/app/di.dart';

/// Example demonstrating ProductCard with wishlist functionality
class ProductCardWishlistExample extends StatelessWidget {
  const ProductCardWishlistExample({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<WishlistCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ProductCard with Wishlist'),
          actions: [
            BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, state) {
                int count = 0;
                if (state is WishlistLoaded) {
                  count = state.wishlistItems.length;
                }
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Center(
                    child: Text(
                      'Wishlist ($count)',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Products with Wishlist',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Grid of product cards with wishlist functionality
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
                children: List.generate(6, (index) {
                  final sampleProducts = _getSampleProducts();
                  final product = sampleProducts[index % sampleProducts.length];

                  return ProductCardFactory.newItemCard(
                    imageUrl: product.images.first,
                    title: product.name,
                    price: '\$${product.price.toStringAsFixed(2)}',
                    originalPrice: product.originalPrice != null
                        ? '\$${product.originalPrice!.toStringAsFixed(2)}'
                        : null,
                    discount: product.discount,
                    product: product,
                    showWishlistIcon: true,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tapped on ${product.name}'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  );
                }),
              ),

              const SizedBox(height: 32),

              // Flash sale products
              const Text(
                'Flash Sale Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    final sampleProducts = _getSampleProducts();
                    final product = sampleProducts[index];

                    return ProductCardFactory.flashSaleCard(
                      imageUrl: product.images.first,
                      title: product.name,
                      price: '\$${product.price.toStringAsFixed(2)}',
                      originalPrice:
                          '\$${product.originalPrice!.toStringAsFixed(2)}',
                      discount: product.discount!,
                      product: product,
                      showWishlistIcon: true,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Tapped on ${product.name}'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Wishlist status section
              BlocBuilder<WishlistCubit, WishlistState>(
                builder: (context, state) {
                  if (state is WishlistLoaded) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Wishlist Status (${state.wishlistItems.length} items)',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (state.wishlistItems.isEmpty)
                              const Text('No items in wishlist')
                            else
                              ...state.wishlistItems.map(
                                (productId) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2.0,
                                  ),
                                  child: Text('• Product ID: $productId'),
                                ),
                              ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                context.read<WishlistCubit>().clearWishlist();
                              },
                              child: const Text('Clear Wishlist'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return const CircularProgressIndicator();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Product> _getSampleProducts() {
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
        reviewCount: 128,
        colors: ['Black', 'White'],
        sizes: ['One Size'],
        inStock: true,
        stockQuantity: 50,
        brand: 'AudioBrand',
        createdAt: DateTime.now(),
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Feature-rich smartwatch with health tracking',
        price: 299.99,
        originalPrice: 399.99,
        discount: '-25%',
        images: [
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
        ],
        categoryId: 'electronics',
        categoryName: 'Electronics',
        rating: 4.7,
        reviewCount: 89,
        colors: ['Silver', 'Gold', 'Black'],
        sizes: ['S', 'M', 'L'],
        inStock: true,
        stockQuantity: 25,
        brand: 'WatchBrand',
        createdAt: DateTime.now(),
      ),
      Product(
        id: '3',
        name: 'Laptop Backpack',
        description: 'Durable laptop backpack with multiple compartments',
        price: 79.99,
        images: [
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
        ],
        categoryId: 'accessories',
        categoryName: 'Accessories',
        rating: 4.3,
        reviewCount: 67,
        colors: ['Black', 'Navy', 'Grey'],
        sizes: ['One Size'],
        inStock: true,
        stockQuantity: 100,
        brand: 'BagBrand',
        createdAt: DateTime.now(),
      ),
      Product(
        id: '4',
        name: 'Running Shoes',
        description: 'Comfortable running shoes with excellent support',
        price: 129.99,
        originalPrice: 159.99,
        discount: '-19%',
        images: [
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
        ],
        categoryId: 'footwear',
        categoryName: 'Footwear',
        rating: 4.6,
        reviewCount: 203,
        colors: ['White', 'Black', 'Red'],
        sizes: ['7', '8', '9', '10', '11'],
        inStock: true,
        stockQuantity: 75,
        brand: 'ShoeBrand',
        createdAt: DateTime.now(),
      ),
    ];
  }
}
