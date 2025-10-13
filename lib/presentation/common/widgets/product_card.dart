import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/domain/models/product.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;
  final String? originalPrice;
  final String? discount;
  final double? width;
  final double? height;
  final double? minHeight;
  final double? imageHeight;
  final VoidCallback? onTap;
  final bool showShadow;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final int? maxLines;
  final TextStyle? titleStyle;
  final TextStyle? priceStyle;
  final Product? product;
  final bool showWishlistIcon;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    this.originalPrice,
    this.discount,
    this.width = 140,
    this.height,
    this.minHeight,
    this.imageHeight = 100,
    this.onTap,
    this.showShadow = true,
    this.margin,
    this.padding,
    this.borderRadius,
    this.maxLines = 2,
    this.titleStyle,
    this.priceStyle,
    this.product,
    this.showWishlistIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        constraints: minHeight != null
            ? BoxConstraints(minHeight: minHeight!)
            : null,
        margin: margin ?? EdgeInsets.only(right: AppSize.s12),
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? BorderRadius.circular(AppSize.s12),
          border: Border.all(color: ColorManager.grey.withOpacity(0.3)),
          color: Colors.transparent,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image Container with Discount Badge and Wishlist
            Stack(
              children: [
                Container(
                  height: imageHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    boxShadow: showShadow
                        ? [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: .102),
                              spreadRadius: 0,
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ]
                        : null,
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                    borderRadius:
                        borderRadius ?? BorderRadius.circular(AppSize.s12),
                  ),
                ),
                // Wishlist Icon
                if (showWishlistIcon && product != null)
                  Positioned(
                    top: AppSize.s8,
                    left: AppSize.s8,
                    child: BlocBuilder<WishlistCubit, WishlistState>(
                      builder: (context, state) {
                        bool isInWishlist = false;
                        if (state is WishlistLoaded) {
                          isInWishlist = state.wishlistItems.contains(
                            product!.id,
                          );
                        }

                        return GestureDetector(
                          onTap: () {
                            context.read<WishlistCubit>().toggleWishlist(
                              product!,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(AppPadding.p8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isInWishlist
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isInWishlist
                                  ? Colors.red
                                  : ColorManager.grey,
                              size: 18,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                // Discount Badge
                if (discount != null)
                  Positioned(
                    top: AppSize.s8,
                    right: AppSize.s8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p8,
                        vertical: AppPadding.p4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(AppSize.s12),
                      ),
                      child: Text(
                        discount!,
                        style: getBoldStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Content Padding
            Padding(
              padding: padding ?? const EdgeInsets.all(AppPadding.p12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,

                    style:
                        titleStyle ??
                        getRegularStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.black,
                        ),
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSize.s4),

                  // Price Section
                  if (originalPrice != null && discount != null)
                    // Show both original price (strikethrough) and discounted price
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          originalPrice!,
                          style:
                              getRegularStyle(
                                fontSize: FontSize.s12,
                                color: ColorManager.grey,
                              ).copyWith(
                                decoration: TextDecoration.lineThrough,
                                decorationColor: ColorManager.grey,
                              ),
                        ),
                        Text(
                          price,
                          style:
                              priceStyle ??
                              getBoldStyle(
                                fontSize: FontSize.s16,
                                color: Colors.red,
                              ),
                        ),
                      ],
                    )
                  else
                    // Show only current price
                    Text(
                      price,
                      style:
                          priceStyle ??
                          getBoldStyle(
                            fontSize: FontSize.s16,
                            color: ColorManager.black,
                          ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Factory methods for different product card styles
class ProductCardFactory {
  // Standard new items card
  static Widget newItemCard({
    required String imageUrl,
    required String title,
    required String price,
    String? originalPrice,
    String? discount,
    double? minHeight,
    VoidCallback? onTap,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      onTap: onTap,
      width: 140,
      minHeight: minHeight ?? 180,
      imageHeight: 100,
      maxLines: 1,
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }

  // Small product card
  static Widget smallCard({
    required String imageUrl,
    required String title,
    required String price,
    String? originalPrice,
    String? discount,
    double? minHeight,
    VoidCallback? onTap,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      onTap: onTap,
      width: 120,
      minHeight: minHeight ?? 150,
      imageHeight: 80,
      padding: const EdgeInsets.all(AppPadding.p8),
      titleStyle: getRegularStyle(
        fontSize: FontSize.s12,
        color: ColorManager.black,
      ),
      priceStyle: getBoldStyle(
        fontSize: FontSize.s14,
        color: ColorManager.black,
      ),
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }

  // Large product card
  static Widget largeCard({
    required String imageUrl,
    required String title,
    required String price,
    String? originalPrice,
    String? discount,
    double? minHeight,
    VoidCallback? onTap,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      onTap: onTap,
      width: 180,
      minHeight: minHeight ?? 220,
      imageHeight: 140,
      padding: const EdgeInsets.all(AppPadding.p16),
      titleStyle: getMediumStyle(
        fontSize: FontSize.s14,
        color: ColorManager.black,
      ),
      priceStyle: getBoldStyle(
        fontSize: FontSize.s18,
        color: ColorManager.black,
      ),
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }

  // Flash sale/discount card (content-based height)
  static Widget flashSaleCard({
    required String imageUrl,
    required String title,
    required String price,
    required String originalPrice,
    required String discount,
    VoidCallback? onTap,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      onTap: onTap,
      width: 140,
      // No minHeight - content determines height
      imageHeight: 100,
      maxLines: 1, // Keep title short for flash sale
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }

  // Standard discount card
  static Widget discountCard({
    required String imageUrl,
    required String title,
    required String price,
    required String originalPrice,
    required String discount,
    VoidCallback? onTap,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      onTap: onTap,
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }

  // Custom card with full customization
  static Widget customCard({
    required String imageUrl,
    required String title,
    required String price,
    String? originalPrice,
    String? discount,
    double? width,
    double? height,
    double? minHeight,
    double? imageHeight,
    VoidCallback? onTap,
    bool showShadow = true,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
    int? maxLines,
    TextStyle? titleStyle,
    TextStyle? priceStyle,
    Product? product,
    bool showWishlistIcon = false,
  }) {
    return ProductCard(
      imageUrl: imageUrl,
      title: title,
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      width: width,
      height: height,
      minHeight: minHeight,
      imageHeight: imageHeight,
      onTap: onTap,
      showShadow: showShadow,
      margin: margin,
      padding: padding,
      borderRadius: borderRadius,
      maxLines: maxLines,
      titleStyle: titleStyle,
      priceStyle: priceStyle,
      product: product,
      showWishlistIcon: showWishlistIcon,
    );
  }
}
