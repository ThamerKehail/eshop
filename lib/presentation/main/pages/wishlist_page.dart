import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';

/// Simple wishlist page to view all wishlist items
class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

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
              return _buildEmptyWishlist();
            }

            return Padding(
              padding: const EdgeInsets.all(AppPadding.p16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${state.wishlistItems.length} ${state.wishlistItems.length == 1 ? 'item' : 'items'} in your wishlist',
                    style: getMediumStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.grey,
                    ),
                  ),
                  const SizedBox(height: AppSize.s16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.wishlistItems.length,
                      itemBuilder: (context, index) {
                        final productId = state.wishlistItems[index];
                        return _buildWishlistItem(context, productId, index);
                      },
                    ),
                  ),
                ],
              ),
            );
          } else if (state is WishlistError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: ColorManager.grey),
                  const SizedBox(height: AppSize.s16),
                  Text(
                    'Error loading wishlist',
                    style: getMediumStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.grey,
                    ),
                  ),
                  const SizedBox(height: AppSize.s8),
                  Text(
                    state.message,
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_outline, size: 80, color: ColorManager.grey),
          const SizedBox(height: AppSize.s24),
          Text(
            'Your wishlist is empty',
            style: getBoldStyle(
              fontSize: FontSize.s20,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          Text(
            'Start adding items you love to your wishlist',
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSize.s24),
          ElevatedButton(
            onPressed: () {
              // Navigate back to shopping
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p32,
                vertical: AppPadding.p12,
              ),
            ),
            child: Text(
              'start_shopping'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistItem(BuildContext context, String productId, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSize.s12),
      child: ListTile(
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSize.s8),
            color: ColorManager.grey.withOpacity(0.1),
          ),
          child: Icon(Icons.image, color: ColorManager.grey),
        ),
        title: Text(
          'Product $productId',
          style: getMediumStyle(
            fontSize: FontSize.s16,
            color: ColorManager.black,
          ),
        ),
        subtitle: Text(
          'Added to wishlist',
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.grey,
          ),
        ),
        trailing: IconButton(
          onPressed: () {
            context.read<WishlistCubit>().removeFromWishlist(productId);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Removed from wishlist'),
                duration: const Duration(seconds: 2),
              ),
            );
          },
          icon: Icon(Icons.favorite, color: Colors.red),
        ),
        onTap: () {
          // Navigate to product details
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('View Product $productId'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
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

// Global navigator key for navigation outside of widget context
class NavigatorKey {
  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  static GlobalKey<NavigatorState> get currentState => _navigatorKey;
}
