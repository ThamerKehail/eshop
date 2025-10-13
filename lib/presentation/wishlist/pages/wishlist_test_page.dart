import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/domain/models/sample_products.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

/// Test page to demonstrate wishlist functionality with complete Product objects
class WishlistTestPage extends StatelessWidget {
  const WishlistTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleProducts = SampleProducts.getSampleProducts();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Wishlist Test - Save Complete Products',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        backgroundColor: ColorManager.white,
        elevation: 0,
      ),
      backgroundColor: ColorManager.white,
      body: Padding(
        padding: const EdgeInsets.all(AppPadding.p16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tap the heart icons to add/remove products from wishlist.',
              style: getMediumStyle(
                fontSize: FontSize.s16,
                color: ColorManager.grey,
              ),
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'Products will be saved with complete data including:',
              style: getBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              '• Full product information (name, price, description)\n'
              '• Images and category details\n'
              '• Discount information\n'
              '• Brand and specifications\n'
              '• Stock and rating data',
              style: getRegularStyle(
                fontSize: FontSize.s12,
                color: ColorManager.grey,
              ),
            ),
            const SizedBox(height: AppSize.s24),
            Text(
              'Sample Products:',
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSize.s12,
                  mainAxisSpacing: AppSize.s12,
                  childAspectRatio: 0.7,
                ),
                itemCount: sampleProducts.length,
                itemBuilder: (context, index) {
                  final product = sampleProducts[index];

                  return ProductCardFactory.customCard(
                    imageUrl: product.images.isNotEmpty
                        ? product.images.first
                        : 'https://via.placeholder.com/200',
                    title: product.name,
                    price: '\$${product.price.toStringAsFixed(2)}',
                    originalPrice: product.originalPrice != null
                        ? '\$${product.originalPrice!.toStringAsFixed(2)}'
                        : null,
                    discount: product.hasDiscount ? product.discountText : null,
                    width: double.infinity,
                    margin: EdgeInsets.zero,
                    product: product,
                    showWishlistIcon: true,
                    onTap: () {
                      _showProductDetails(context, product);
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: AppSize.s16),
            // Show current wishlist count
            BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, state) {
                if (state is WishlistLoaded) {
                  return Container(
                    padding: const EdgeInsets.all(AppPadding.p16),
                    decoration: BoxDecoration(
                      color: ColorManager.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSize.s8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Wishlist Items: ${state.wishlistProducts.length}',
                          style: getBoldStyle(
                            fontSize: FontSize.s16,
                            color: ColorManager.primary,
                          ),
                        ),
                        if (state.wishlistProducts.isNotEmpty)
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/wishlist');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorManager.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p16,
                                vertical: AppPadding.p8,
                              ),
                            ),
                            child: Text(
                              'View Wishlist',
                              style: getMediumStyle(
                                fontSize: FontSize.s14,
                                color: ColorManager.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showProductDetails(BuildContext context, product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(AppPadding.p20),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle bar
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: ColorManager.grey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSize.s20),

                    Text(
                      product.name,
                      style: getBoldStyle(
                        fontSize: FontSize.s20,
                        color: ColorManager.black,
                      ),
                    ),
                    const SizedBox(height: AppSize.s8),

                    Row(
                      children: [
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: getBoldStyle(
                            fontSize: FontSize.s18,
                            color: ColorManager.primary,
                          ),
                        ),
                        if (product.originalPrice != null) ...[
                          const SizedBox(width: AppSize.s8),
                          Text(
                            '\$${product.originalPrice!.toStringAsFixed(2)}',
                            style: getRegularStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.grey,
                            ).copyWith(decoration: TextDecoration.lineThrough),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSize.s16),

                    Text(
                      'Description',
                      style: getBoldStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.black,
                      ),
                    ),
                    const SizedBox(height: AppSize.s8),
                    Text(
                      product.description,
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.grey,
                      ),
                    ),
                    const SizedBox(height: AppSize.s16),

                    Row(
                      children: [
                        Expanded(
                          child: _buildDetailItem('Brand', product.brand),
                        ),
                        Expanded(
                          child: _buildDetailItem(
                            'Category',
                            product.categoryName,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.s12),

                    Row(
                      children: [
                        Expanded(
                          child: _buildDetailItem(
                            'Rating',
                            '${product.rating}/5.0',
                          ),
                        ),
                        Expanded(
                          child: _buildDetailItem(
                            'Reviews',
                            '${product.reviewCount}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSize.s12),

                    Row(
                      children: [
                        Expanded(
                          child: _buildDetailItem(
                            'Stock',
                            '${product.stockQuantity}',
                          ),
                        ),
                        Expanded(
                          child: _buildDetailItem(
                            'In Stock',
                            product.inStock ? 'Yes' : 'No',
                          ),
                        ),
                      ],
                    ),

                    if (product.colors.isNotEmpty) ...[
                      const SizedBox(height: AppSize.s16),
                      Text(
                        'Available Colors',
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.black,
                        ),
                      ),
                      const SizedBox(height: AppSize.s8),
                      Text(
                        product.colors.join(', '),
                        style: getRegularStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.grey,
                        ),
                      ),
                    ],

                    if (product.sizes.isNotEmpty) ...[
                      const SizedBox(height: AppSize.s12),
                      Text(
                        'Available Sizes',
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.black,
                        ),
                      ),
                      const SizedBox(height: AppSize.s8),
                      Text(
                        product.sizes.join(', '),
                        style: getRegularStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.grey,
                        ),
                      ),
                    ],

                    const SizedBox(height: AppSize.s20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: getMediumStyle(
            fontSize: FontSize.s12,
            color: ColorManager.grey,
          ),
        ),
        const SizedBox(height: AppSize.s4),
        Text(
          value,
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.black,
          ),
        ),
      ],
    );
  }
}
