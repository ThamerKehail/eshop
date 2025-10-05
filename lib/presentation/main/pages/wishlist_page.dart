import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  // Mock wishlist items data
  List<WishlistItem> wishlistItems = [
    WishlistItem(
      id: '1',
      name: 'MacBook Pro 16"',
      price: 2499.99,
      originalPrice: 2799.99,
      image: 'assets/images/macbook.jpg',
      isOnSale: true,
      rating: 4.8,
      reviewCount: 234,
    ),
    WishlistItem(
      id: '2',
      name: 'Nike Air Max 270',
      price: 149.99,
      originalPrice: 179.99,
      image: 'assets/images/nike.jpg',
      isOnSale: true,
      rating: 4.5,
      reviewCount: 189,
    ),
    WishlistItem(
      id: '3',
      name: 'Sony WH-1000XM5',
      price: 399.99,
      originalPrice: 399.99,
      image: 'assets/images/headphones.jpg',
      isOnSale: false,
      rating: 4.9,
      reviewCount: 445,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: wishlistItems.isEmpty
            ? _buildEmptyWishlist()
            : _buildWishlistWithItems(),
      ),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppPadding.p32),
              decoration: BoxDecoration(
                color: ColorManager.extraLightGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_outline,
                size: AppSize.s64,
                color: ColorManager.textLightGrey,
              ),
            ),
            const SizedBox(height: AppSize.s24),
            Text(
              StringsManager.emptyWishlist,
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s12),
            Text(
              'Save items you love to your wishlist',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.darkGrey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s32),
            SizedBox(
              width: double.infinity,
              height: AppSize.s56,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to home or products page
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  foregroundColor: ColorManager.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s16),
                  ),
                ),
                child: Text(
                  StringsManager.startShopping,
                  style: getSemiBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWishlistWithItems() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSize.s16,
              mainAxisSpacing: AppSize.s16,
              childAspectRatio: 0.75,
            ),
            itemCount: wishlistItems.length,
            itemBuilder: (context, index) {
              return _buildWishlistItem(wishlistItems[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            StringsManager.myWishlist,
            style: getBoldStyle(
              fontSize: FontSize.s28,
              color: ColorManager.black,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p12,
              vertical: AppPadding.p8,
            ),
            decoration: BoxDecoration(
              color: ColorManager.secondPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSize.s20),
            ),
            child: Text(
              '${wishlistItems.length} items',
              style: getSemiBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.secondPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistItem(WishlistItem item) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s16),
        boxShadow: [
          BoxShadow(
            color: ColorManager.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image and Wishlist Button
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorManager.extraLightGrey,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(AppSize.s16),
                      topRight: Radius.circular(AppSize.s16),
                    ),
                  ),
                  child: Icon(
                    Icons.image,
                    color: ColorManager.textLightGrey,
                    size: AppSize.s48,
                  ),
                ),
                // Sale Badge
                if (item.isOnSale)
                  Positioned(
                    top: AppSize.s8,
                    left: AppSize.s8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p8,
                        vertical: AppPadding.p8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.error,
                        borderRadius: BorderRadius.circular(AppSize.s12),
                      ),
                      child: Text(
                        'SALE',
                        style: getBoldStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ),
                // Remove from Wishlist Button
                Positioned(
                  top: AppSize.s8,
                  right: AppSize.s8,
                  child: GestureDetector(
                    onTap: () => _removeFromWishlist(item.id),
                    child: Container(
                      padding: const EdgeInsets.all(AppPadding.p8),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: ColorManager.grey.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.favorite,
                        color: ColorManager.error,
                        size: AppSize.s16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(AppPadding.p12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: getSemiBoldStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSize.s4),
                  // Rating
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: AppSize.s14),
                      const SizedBox(width: AppSize.s4),
                      Text(
                        '${item.rating} (${item.reviewCount})',
                        style: getRegularStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.darkGrey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Price and Add to Cart
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$${item.price.toStringAsFixed(2)}',
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: ColorManager.primary,
                            ),
                          ),
                          if (item.isOnSale)
                            Text(
                              '\$${item.originalPrice.toStringAsFixed(2)}',
                              style:
                                  getRegularStyle(
                                    fontSize: FontSize.s12,
                                    color: ColorManager.textLightGrey,
                                  ).copyWith(
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => _addToCart(item),
                        child: Container(
                          padding: const EdgeInsets.all(AppPadding.p8),
                          decoration: BoxDecoration(
                            color: ColorManager.primary,
                            borderRadius: BorderRadius.circular(AppSize.s8),
                          ),
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            color: ColorManager.white,
                            size: AppSize.s16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _removeFromWishlist(String itemId) {
    setState(() {
      wishlistItems.removeWhere((item) => item.id == itemId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item removed from wishlist'),
        backgroundColor: ColorManager.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
      ),
    );
  }

  void _addToCart(WishlistItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        backgroundColor: ColorManager.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
        action: SnackBarAction(
          label: 'View Cart',
          textColor: ColorManager.white,
          onPressed: () {
            // Navigate to cart page
          },
        ),
      ),
    );
  }
}

// Wishlist Item Model
class WishlistItem {
  final String id;
  final String name;
  final double price;
  final double originalPrice;
  final String image;
  final bool isOnSale;
  final double rating;
  final int reviewCount;

  WishlistItem({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.image,
    required this.isOnSale,
    required this.rating,
    required this.reviewCount,
  });
}
