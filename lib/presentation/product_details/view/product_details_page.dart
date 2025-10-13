import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/presentation/cart/view/cart_page.dart';
import 'package:eshop/presentation/common/cubit/cart_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class ProductDetailsWrapper extends StatelessWidget {
  final Product product;

  const ProductDetailsWrapper({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CartCubit>(),
      child: ProductDetailsPage(product: product),
    );
  }
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int _currentImageIndex = 0;
  String? _selectedColor;
  String? _selectedSize;
  int _quantity = 1;
  bool _isFavorite = false;
  bool _showFullDescription = false;

  @override
  void initState() {
    super.initState();
    _isFavorite = false;
    if (widget.product.colors.isNotEmpty) {
      _selectedColor = widget.product.colors.first;
    }
    if (widget.product.sizes.isNotEmpty) {
      _selectedSize = widget.product.sizes.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartCubit, CartState>(
      listener: (context, state) {
        if (state is CartAddedSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.result.message,
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white,
                ),
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: 'view_cart'.tr(),
                textColor: ColorManager.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartPageWrapper(),
                    ),
                  );
                },
              ),
            ),
          );
        } else if (state is CartUpdatedSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.result.message,
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white,
                ),
              ),
              backgroundColor: Colors.blue,
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: 'view_cart'.tr(),
                textColor: ColorManager.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartPageWrapper(),
                    ),
                  );
                },
              ),
            ),
          );
        } else if (state is CartError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white,
                ),
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: CustomScrollView(
          slivers: [
            _buildSliverAppBar(),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImageCarousel(),
                  _buildProductInfo(),
                  _buildColorSelection(),
                  _buildSizeSelection(),
                  _buildDescription(),
                  _buildSpecifications(),
                  _buildReviews(),
                  _buildRelatedProducts(),
                  const SizedBox(height: AppSize.s100), // Space for bottom bar
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      pinned: true,
      backgroundColor: ColorManager.white,
      foregroundColor: ColorManager.black,
      elevation: 0,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(AppPadding.p8),
          decoration: BoxDecoration(
            color: ColorManager.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: ColorManager.black.withValues(alpha: .1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            Icons.arrow_back_ios_new,
            size: AppSize.s18,
            color: ColorManager.black,
          ),
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(AppPadding.p8),
            decoration: BoxDecoration(
              color: ColorManager.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: ColorManager.black.withValues(alpha: .1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.share,
              size: AppSize.s18,
              color: ColorManager.black,
            ),
          ),
          onPressed: () {
            // Share functionality
          },
        ),
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(AppPadding.p8),
            decoration: BoxDecoration(
              color: ColorManager.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: ColorManager.black.withValues(alpha: .1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              size: AppSize.s18,
              color: _isFavorite ? Colors.red : ColorManager.black,
            ),
          ),
          onPressed: () {
            setState(() {
              _isFavorite = !_isFavorite;
            });
          },
        ),
        const SizedBox(width: AppSize.s8),
      ],
    );
  }

  Widget _buildImageCarousel() {
    return Container(
      height: 350,
      color: ColorManager.lightGrey.withOpacity(0.1),
      child: Stack(
        children: [
          CarouselSlider.builder(
            itemCount: widget.product.images.length,
            itemBuilder: (context, index, realIndex) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: AppSize.s8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSize.s12),
                  image: DecorationImage(
                    image: NetworkImage(widget.product.images[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 350,
              viewportFraction: 0.9,
              enlargeCenterPage: true,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentImageIndex = index;
                });
              },
            ),
          ),
          Positioned(
            bottom: AppSize.s16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: widget.product.images.asMap().entries.map((entry) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: AppSize.s4),
                  width: _currentImageIndex == entry.key
                      ? AppSize.s24
                      : AppSize.s8,
                  height: AppSize.s8,
                  decoration: BoxDecoration(
                    color: _currentImageIndex == entry.key
                        ? ColorManager.primary
                        : ColorManager.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppSize.s4),
                  ),
                );
              }).toList(),
            ),
          ),
          if (widget.product.hasDiscount)
            Positioned(
              top: AppSize.s16,
              right: AppSize.s16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p12,
                  vertical: AppPadding.p4,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(AppSize.s20),
                ),
                child: Text(
                  widget.product.discountText,
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProductInfo() {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p12,
              vertical: AppPadding.p4,
            ),
            decoration: BoxDecoration(
              color: ColorManager.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSize.s20),
            ),
            child: Text(
              widget.product.categoryName,
              style: getMediumStyle(
                fontSize: FontSize.s12,
                color: ColorManager.primary,
              ),
            ),
          ),
          const SizedBox(height: AppSize.s12),

          // Product Name
          Text(
            widget.product.name,
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),

          // Brand
          Text(
            'by ${widget.product.brand}',
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.grey,
            ),
          ),
          const SizedBox(height: AppSize.s12),

          // Rating and Reviews
          Row(
            children: [
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < widget.product.rating.floor()
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.orange,
                    size: AppSize.s18,
                  );
                }),
              ),
              const SizedBox(width: AppSize.s8),
              Text(
                '${widget.product.rating}',
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(width: AppSize.s4),
              Text(
                '(${widget.product.reviewCount} reviews)',
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s16),

          // Price
          Row(
            children: [
              if (widget.product.hasDiscount) ...[
                Text(
                  '\$${widget.product.originalPrice?.toStringAsFixed(2)}',
                  style:
                      getRegularStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.grey,
                      ).copyWith(
                        decoration: TextDecoration.lineThrough,
                        decorationColor: ColorManager.grey,
                      ),
                ),
                const SizedBox(width: AppSize.s8),
              ],
              Text(
                '\$${widget.product.price.toStringAsFixed(2)}',
                style: getBoldStyle(
                  fontSize: FontSize.s28,
                  color: widget.product.hasDiscount
                      ? Colors.red
                      : ColorManager.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s16),

          // Stock Status
          Row(
            children: [
              Icon(
                widget.product.inStock ? Icons.check_circle : Icons.cancel,
                color: widget.product.inStock ? Colors.green : Colors.red,
                size: AppSize.s18,
              ),
              const SizedBox(width: AppSize.s8),
              Text(
                widget.product.inStock
                    ? '${'in_stock'.tr()} (${widget.product.stockQuantity} ${'available'.tr()})'
                    : 'out_of_stock'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: widget.product.inStock ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorSelection() {
    if (widget.product.colors.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'color'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          SizedBox(
            height: AppSize.s50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.product.colors.length,
              itemBuilder: (context, index) {
                final color = widget.product.colors[index];
                final isSelected = _selectedColor == color;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColor = color;
                    });
                  },
                  child: Container(
                    width: AppSize.s50,
                    height: AppSize.s50,
                    margin: EdgeInsets.only(right: AppSize.s12),
                    decoration: BoxDecoration(
                      color: _getColorFromName(color),
                      borderRadius: BorderRadius.circular(AppSize.s8),
                      border: Border.all(
                        color: isSelected
                            ? ColorManager.primary
                            : ColorManager.grey.withOpacity(0.3),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            color: _getContrastColor(_getColorFromName(color)),
                            size: AppSize.s20,
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSize.s20),
        ],
      ),
    );
  }

  Widget _buildSizeSelection() {
    if (widget.product.sizes.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'size'.tr(),
                style: getBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Show size guide
                },
                child: Text(
                  'size_guide'.tr(),
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s12),
          Wrap(
            spacing: AppSize.s12,
            runSpacing: AppSize.s8,
            children: widget.product.sizes.map((size) {
              final isSelected = _selectedSize == size;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSize = size;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPadding.p16,
                    vertical: AppPadding.p12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppSize.s8),
                    border: Border.all(
                      color: isSelected
                          ? ColorManager.primary
                          : ColorManager.grey.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    size,
                    style: getMediumStyle(
                      fontSize: FontSize.s14,
                      color: isSelected
                          ? ColorManager.white
                          : ColorManager.black,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSize.s20),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    const maxLines = 3;
    final shouldTruncate = widget.product.description.length > 200;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'description'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          Text(
            widget.product.description,
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
            maxLines: _showFullDescription
                ? null
                : (shouldTruncate ? maxLines : null),
            overflow: _showFullDescription ? null : TextOverflow.ellipsis,
          ),
          if (shouldTruncate) ...[
            const SizedBox(height: AppSize.s8),
            GestureDetector(
              onTap: () {
                setState(() {
                  _showFullDescription = !_showFullDescription;
                });
              },
              child: Text(
                _showFullDescription ? 'show_less'.tr() : 'read_more'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.primary,
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSize.s20),
        ],
      ),
    );
  }

  Widget _buildSpecifications() {
    if (widget.product.specifications == null ||
        widget.product.specifications!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'specifications'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          Container(
            padding: const EdgeInsets.all(AppPadding.p16),
            decoration: BoxDecoration(
              color: ColorManager.lightGrey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSize.s12),
            ),
            child: Column(
              children: widget.product.specifications!.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSize.s8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          entry.key,
                          style: getMediumStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.black,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSize.s16),
                      Expanded(
                        flex: 2,
                        child: Text(
                          entry.value.toString(),
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSize.s20),
        ],
      ),
    );
  }

  Widget _buildReviews() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Reviews (${widget.product.reviewCount})',
                style: getBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Navigate to reviews page
                },
                child: Text(
                  'See All',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s12),
          // Sample reviews - replace with real data
          _buildReviewItem(),
          _buildReviewItem(),
          const SizedBox(height: AppSize.s20),
        ],
      ),
    );
  }

  Widget _buildReviewItem() {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s16),
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.lightGrey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.s12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: AppSize.s20,
                backgroundColor: ColorManager.primary.withOpacity(0.1),
                child: Text(
                  'JD',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primary,
                  ),
                ),
              ),
              const SizedBox(width: AppSize.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: getMediumStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.black,
                      ),
                    ),
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < 4 ? Icons.star : Icons.star_border,
                              color: Colors.orange,
                              size: AppSize.s16,
                            );
                          }),
                        ),
                        const SizedBox(width: AppSize.s8),
                        Text(
                          '2 days ago',
                          style: getRegularStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s12),
          Text(
            'Great product! The quality is excellent and delivery was fast. Highly recommended.',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedProducts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'You might also like',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5, // Replace with real related products
              itemBuilder: (context, index) {
                return Container(
                  width: 140,
                  margin: EdgeInsets.only(right: AppSize.s12),
                  decoration: BoxDecoration(
                    color: ColorManager.lightGrey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSize.s12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(AppSize.s12),
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://c.files.bbci.co.uk/5314/live/266c1290-2c99-11ef-90b1-bf36248cf254.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppPadding.p8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Related Product ${index + 1}',
                              style: getMediumStyle(
                                fontSize: FontSize.s12,
                                color: ColorManager.black,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSize.s4),
                            Text(
                              '\$${(29.99 + index * 10).toStringAsFixed(2)}',
                              style: getBoldStyle(
                                fontSize: FontSize.s14,
                                color: ColorManager.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withValues(alpha: .1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Quantity Selector
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: ColorManager.grey.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(AppSize.s8),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _quantity > 1
                        ? () {
                            setState(() {
                              _quantity--;
                            });
                          }
                        : null,
                    icon: Icon(
                      Icons.remove,
                      size: AppSize.s18,
                      color: _quantity > 1
                          ? ColorManager.black
                          : ColorManager.grey,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _quantity.toString(),
                      style: getMediumStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.black,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _quantity < widget.product.stockQuantity
                        ? () {
                            setState(() {
                              _quantity++;
                            });
                          }
                        : null,
                    icon: Icon(
                      Icons.add,
                      size: AppSize.s18,
                      color: _quantity < widget.product.stockQuantity
                          ? ColorManager.black
                          : ColorManager.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSize.s16),

            // Add to Cart Button
            Expanded(
              flex: 2,
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  final isLoading = state is CartLoading;
                  return ElevatedButton(
                    onPressed: widget.product.inStock && !isLoading
                        ? () {
                            _addToCart();
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.primary,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSize.s12),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                ColorManager.white,
                              ),
                            ),
                          )
                        : Text(
                            widget.product.inStock
                                ? 'add_to_cart'.tr()
                                : 'out_of_stock'.tr(),
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: ColorManager.white,
                            ),
                          ),
                  );
                },
              ),
            ),
            const SizedBox(width: AppSize.s12),

            // Update Cart Button
            Expanded(
              flex: 1,
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  final isLoading = state is CartLoading;
                  return ElevatedButton(
                    onPressed: widget.product.inStock && !isLoading
                        ? () {
                            _updateCart();
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppPadding.p16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSize.s12),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                ColorManager.white,
                              ),
                            ),
                          )
                        : Text(
                            'Update',
                            style: getBoldStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.white,
                            ),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart() {
    // Add to cart using API
    context.read<CartCubit>().addToCart(
      productId: widget.product.id,
      quantity: _quantity,
    );
  }

  void _updateCart() {
    // Update cart using API
    context.read<CartCubit>().updateCart(
      productId: widget.product.id,
      quantity: _quantity,
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'pink':
        return Colors.pink;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'grey':
      case 'gray':
        return Colors.grey;
      case 'brown':
        return Colors.brown;
      default:
        return ColorManager.primary;
    }
  }

  Color _getContrastColor(Color color) {
    // Calculate the perceptive luminance
    double luminance =
        (0.299 * color.red + 0.587 * color.green + 0.114 * color.blue) / 255;

    if (luminance > 0.5) {
      return Colors.black; // bright colors - black font
    } else {
      return Colors.white; // dark colors - white font
    }
  }
}
