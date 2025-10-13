import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

class WishlistViewPage extends StatelessWidget {
  const WishlistViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Wishlist',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        backgroundColor: ColorManager.white,
        elevation: 0,
        centerTitle: false,
        actions: [
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              if (state is WishlistLoaded && state.wishlistItems.isNotEmpty) {
                return IconButton(
                  onPressed: () {
                    _showClearWishlistDialog(context);
                  },
                  icon: Icon(Icons.delete_outline, color: ColorManager.grey),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      backgroundColor: ColorManager.white,
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          if (state is WishlistLoaded) {
            if (state.wishlistItems.isEmpty) {
              return _buildEmptyWishlist(context);
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppPadding.p16),
                  child: Text(
                    '${state.wishlistItems.length} ${state.wishlistItems.length == 1 ? 'item' : 'items'} in your wishlist',
                    style: getMediumStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.grey,
                    ),
                  ),
                ),
                Expanded(
                  child: _buildWishlistGrid(context, state.wishlistItems),
                ),
              ],
            );
          } else if (state is WishlistError) {
            return _buildErrorState(state.message);
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildEmptyWishlist(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_outline,
              size: 100,
              color: ColorManager.grey.withOpacity(0.5),
            ),
            const SizedBox(height: AppSize.s24),
            Text(
              'Your wishlist is empty',
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s12),
            Text(
              'Start adding items you love to your wishlist\nby tapping the heart icon on products',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s32),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate back to home tab
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p24,
                  vertical: AppPadding.p12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSize.s8),
                ),
              ),
              icon: Icon(
                Icons.shopping_bag_outlined,
                color: ColorManager.white,
              ),
              label: Text(
                'start_shopping'.tr(),
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWishlistGrid(BuildContext context, List<String> wishlistItems) {
    final wishlistCubit = context.read<WishlistCubit>();
    final wishlistProducts = wishlistCubit.wishlistProducts;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSize.s12,
          mainAxisSpacing: AppSize.s12,
          childAspectRatio: 0.7,
        ),
        itemCount: wishlistProducts.length,
        itemBuilder: (context, index) {
          final product = wishlistProducts[index];
          return _buildWishlistProductCard(context, product);
        },
      ),
    );
  }

  Widget _buildWishlistProductCard(BuildContext context, Product product) {
    return ProductCard(
      imageUrl: product.images.isNotEmpty
          ? product.images.first
          : 'https://via.placeholder.com/300x300?text=No+Image',
      title: product.name,
      price: '\$${product.price.toStringAsFixed(2)}',
      originalPrice: product.originalPrice != null
          ? '\$${product.originalPrice!.toStringAsFixed(2)}'
          : null,
      discount: product.hasDiscount ? product.discountText : null,
      width: double.infinity,
      height: null,
      minHeight: 220,
      imageHeight: 120,
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(AppPadding.p12),
      borderRadius: BorderRadius.circular(AppSize.s12),
      maxLines: 2,
      showShadow: true,
      showWishlistIcon: true, // Show wishlist icon to allow removal
      product: product,
      titleStyle: getMediumStyle(
        fontSize: FontSize.s14,
        color: ColorManager.black,
      ),
      priceStyle: getBoldStyle(
        fontSize: FontSize.s16,
        color: ColorManager.primary,
      ),
      onTap: () {
        _showProductActions(context, product);
      },
    );
  }

  void _showProductActions(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(AppPadding.p20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: getBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSize.s8),
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.primary,
                ),
              ),
              const SizedBox(height: AppSize.s20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        // Navigate to product details
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('View ${product.name}'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppPadding.p12,
                        ),
                      ),
                      icon: Icon(Icons.visibility, color: ColorManager.white),
                      label: Text(
                        'view_product'.tr(),
                        style: getMediumStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSize.s12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.read<WishlistCubit>().removeFromWishlist(
                          product.id,
                        );
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Removed from wishlist'),
                            duration: const Duration(seconds: 2),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                context.read<WishlistCubit>().addToWishlist(
                                  product,
                                );
                              },
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppPadding.p12,
                        ),
                      ),
                      icon: const Icon(Icons.favorite, color: Colors.white),
                      label: Text(
                        'Remove',
                        style: getMediumStyle(
                          fontSize: FontSize.s14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 80, color: ColorManager.grey),
          const SizedBox(height: AppSize.s16),
          Text(
            'Error loading wishlist',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            message,
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSize.s20),
          ElevatedButton(
            onPressed: () {
              // Retry loading wishlist
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _showClearWishlistDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'Clear Wishlist',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          content: Text(
            'Are you sure you want to clear all items from your wishlist?',
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.grey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'Cancel',
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.grey,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<WishlistCubit>().clearWishlist();
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Wishlist cleared'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                'Clear',
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
