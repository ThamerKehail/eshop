import 'package:easy_localization/easy_localization.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:eshop/presentation/common/widgets/see_all.dart';
import 'package:eshop/presentation/common/widgets/countdown_timer.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
import 'package:eshop/presentation/products/cubit/products_cubit.dart';
import 'package:eshop/presentation/products/pages/all_products_page.dart';
import 'package:eshop/presentation/product_details/view/product_details_page.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().initializeCarousel();
    context.read<CategoryCubit>().getCategories();
    context.read<ProductsCubit>().getTopProducts();
    context.read<ProductsCubit>().getNewProducts();
    context.read<ProductsCubit>().getFlashSaleProducts();
  }

  @override
  void dispose() {
    context.read<HomeCubit>().disposeCarousel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSize.s16),
                _buildHeader(),
                const SizedBox(height: AppSize.s16),
                _buildSearchBar(),
                const SizedBox(height: AppSize.s20),
                _buildCarouselSlider(),
                const SizedBox(height: AppSize.s24),
                _buildCategoriesSection(),
                const SizedBox(height: AppSize.s24),
                _buildTopProducts(),
                const SizedBox(height: AppSize.s24),
                _buildNewItems(),
                const SizedBox(height: AppSize.s24),
                _buildFlashSale(),
                const SizedBox(height: AppSize.s24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Shop',
          style: getBoldStyle(
            fontSize: FontSize.s28,
            color: ColorManager.black,
          ),
        ),
        Row(
          children: [
            Icon(Icons.search, color: ColorManager.darkGrey, size: AppSize.s28),
            const SizedBox(width: AppSize.s16),
            Container(
              width: AppSize.s28,
              height: AppSize.s28,
              decoration: BoxDecoration(
                color: ColorManager.primary,
                borderRadius: BorderRadius.circular(AppSize.s8),
              ),
              child: Icon(
                Icons.camera_alt,
                color: ColorManager.white,
                size: AppSize.s16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.s12),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: ColorManager.grey, size: AppSize.s20),
          const SizedBox(width: AppSize.s12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'search'.tr(),
                hintStyle: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.grey,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: AppPadding.p16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselSlider() {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        final bannerData = cubit.getBannerData();

        return Column(
          children: [
            CarouselSlider.builder(
              carouselController: cubit.carouselController,
              itemCount: bannerData.length,
              itemBuilder: (context, index, realIndex) {
                return _buildSaleBanner(index);
              },
              options: CarouselOptions(
                height: 160,
                viewportFraction: 0.8,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 300),
                autoPlayCurve: Curves.easeInOut,
                scrollDirection: Axis.horizontal,
                onPageChanged: (index, reason) {
                  cubit.onPageChanged(index);
                },
              ),
            ),
            const SizedBox(height: AppSize.s12),
            _buildPageIndicator(),
          ],
        );
      },
    );
  }

  Widget _buildSaleBanner(int index) {
    final cubit = context.read<HomeCubit>();
    final bannerData = cubit.getBannerData();
    final banner = bannerData[index];

    return Container(
      width: double.infinity,
      height: 160,
      margin: const EdgeInsets.only(right: AppSize.s1),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: banner['colors'],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSize.s16),
      ),
      child: Stack(
        children: [
          Positioned(
            left: AppPadding.p20,
            top: AppPadding.p20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  banner['title'],
                  style: getBoldStyle(
                    fontSize: FontSize.s28,
                    color: ColorManager.white,
                  ),
                ),
                const SizedBox(height: AppSize.s4),
                Text(
                  banner['subtitle'],
                  style: getRegularStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.white,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: AppPadding.p20,
            top: AppPadding.p20,
            bottom: AppPadding.p20,
            child: Container(
              width: 80,
              decoration: BoxDecoration(
                color: ColorManager.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppSize.s12),
              ),
              child: Icon(
                banner['icon'],
                color: ColorManager.white,
                size: AppSize.s40,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        int currentPage = 0;

        if (state is HomeCarouselInitialized) {
          currentPage = state.currentPage;
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(cubit.realPages, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: AppSize.s4),
              width: currentPage == index ? AppSize.s24 : AppSize.s8,
              height: AppSize.s8,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? ColorManager.primary
                    : ColorManager.lightBlue,
                borderRadius: BorderRadius.circular(AppSize.s4),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'categories'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s21,
                color: ColorManager.black,
              ),
            ),
            SeeAllButton(
              onPressed: () {
                _navigateToAllCategories(context);
              },
            ),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoryLoaded) {
              final categories = state.categories;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: AppSize.s12,
                mainAxisSpacing: AppSize.s12,
                childAspectRatio: 0.9,
                children: List.generate(
                  categories.length >= 4 ? 4 : categories.length,
                  (index) {
                    final category = categories[index];
                    return _buildCategoryCard(category.name, category.images);
                  },
                ),
              );
            } else if (state is CategoryError) {
              return Center(
                child: Text(
                  'Error: ${state.message}',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.error,
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildCategoryCard(String title, List<String> imageUrls) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s12),
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withValues(alpha: .12),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          AppPadding.p8,
        ).copyWith(bottom: AppPadding.p4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2x2 Grid of containers
            categoryItemImages(imageUrls),
            const SizedBox(height: AppSize.s4),
            Text(
              title,
              style: getBoldStyle(
                fontSize: FontSize.s17,
                color: ColorManager.black,
              ),
              textAlign: TextAlign.start,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Expanded categoryItemImages(List<String> imageUrls) {
    return Expanded(
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: AppSize.s8,
        mainAxisSpacing: AppSize.s8,
        children: List.generate(4, (index) {
          return Container(
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(AppSize.s8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSize.s8),
              child: Image.network(imageUrls[index], fit: BoxFit.cover),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTopProducts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'top_products_title'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s21,
                color: ColorManager.black,
              ),
            ),
            SeeAllButton(onPressed: () => _navigateToTopProducts(context)),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsDataState) {
              if (state.isTopProductsLoading && state.topProducts == null) {
                return SizedBox(
                  height: 130,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ColorManager.primary,
                    ),
                  ),
                );
              } else if (state.topProducts != null) {
                final topProducts = state.topProducts!;
                return SizedBox(
                  height: 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: topProducts.length > 10
                        ? 10
                        : topProducts.length,
                    itemBuilder: (context, index) {
                      final product = topProducts[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsWrapper(product: product),
                            ),
                          );
                        },
                        child: Container(
                          width: 100,
                          margin: EdgeInsets.only(right: AppSize.s12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorManager.black.withValues(
                                        alpha: .1,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      product.images.isNotEmpty
                                          ? product.images.first
                                          : 'https://via.placeholder.com/80',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSize.s6),
                              Flexible(
                                child: Text(
                                  product.name,
                                  style: getMediumStyle(
                                    fontSize: FontSize.s12,
                                    color: ColorManager.black,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              } else if (state.topProductsError != null) {
                return SizedBox(
                  height: 130,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: ColorManager.error,
                          size: AppSize.s32,
                        ),
                        const SizedBox(height: AppSize.s8),
                        Text(
                          'Failed to load top products',
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.error,
                          ),
                        ),
                        const SizedBox(height: AppSize.s8),
                        TextButton(
                          onPressed: () {
                            context.read<ProductsCubit>().getTopProducts();
                          },
                          child: Text(
                            'Retry',
                            style: getMediumStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            }
            // Default fallback
            return const SizedBox(height: 120);
          },
        ),
      ],
    );
  }

  Widget _buildNewItems() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'New Items',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            SeeAllButton(onPressed: () => _navigateToNewProducts(context)),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsDataState) {
              if (state.isNewProductsLoading && state.newProducts == null) {
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ColorManager.primary,
                    ),
                  ),
                );
              } else if (state.newProducts != null) {
                final newProducts = state.newProducts!;
                return SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: newProducts.length > 10
                        ? 10
                        : newProducts.length,
                    itemBuilder: (context, index) {
                      final product = newProducts[index];
                      return ProductCardFactory.newItemCard(
                        imageUrl: product.images.isNotEmpty
                            ? product.images.first
                            : 'https://via.placeholder.com/200',
                        title: product.name,
                        price: '\$${product.price.toStringAsFixed(2)}',
                        product: product,
                        showWishlistIcon: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsWrapper(product: product),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              } else if (state.newProductsError != null) {
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: ColorManager.error,
                          size: AppSize.s32,
                        ),
                        const SizedBox(height: AppSize.s8),
                        Text(
                          'Failed to load new products',
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.error,
                          ),
                        ),
                        const SizedBox(height: AppSize.s8),
                        TextButton(
                          onPressed: () {
                            context.read<ProductsCubit>().getNewProducts();
                          },
                          child: Text(
                            'Retry',
                            style: getMediumStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            }
            // Default fallback
            return const SizedBox(height: 200);
          },
        ),
      ],
    );
  }

  Widget _buildFlashSale() {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsDataState) {
          // Calculate countdown duration from flash sale end time
          Duration? countdownDuration;
          if (state.flashSale != null) {
            final now = DateTime.now();
            if (state.flashSale!.endTime.isAfter(now)) {
              countdownDuration = state.flashSale!.endTime.difference(now);
            }
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flash Sale',
                        style: getBoldStyle(
                          fontSize: FontSize.s20,
                          color: ColorManager.black,
                        ),
                      ),
                      if (countdownDuration != null)
                        CountdownTimerFactory.flashSaleTimer(
                          duration: countdownDuration,
                          onFinished: () {
                            // Refresh flash sale when timer ends
                            context
                                .read<ProductsCubit>()
                                .refreshFlashSaleProducts();
                          },
                        )
                      else
                        Text(
                          'Flash Sale Ended',
                          style: getRegularStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.error,
                          ),
                        ),
                    ],
                  ),
                  SeeAllButton(onPressed: () => _navigateToFlashSale(context)),
                ],
              ),
              const SizedBox(height: AppSize.s16),
              if (state.isFlashSaleLoading && state.flashSale == null)
                SizedBox(
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ColorManager.primary,
                    ),
                  ),
                )
              else if (state.flashSale != null)
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSize.s8,
                  mainAxisSpacing: AppSize.s12,
                  childAspectRatio: 0.99,
                  children: List.generate(
                    state.flashSale!.products.length > 6
                        ? 6
                        : state.flashSale!.products.length,
                    (index) {
                      final product = state.flashSale!.products[index];

                      return ProductCardFactory.flashSaleCard(
                        imageUrl: product.images.isNotEmpty
                            ? product.images.first
                            : 'https://via.placeholder.com/200',
                        title: product.name,
                        price: '\$${product.price.toStringAsFixed(2)}',
                        originalPrice: product.originalPrice != null
                            ? '\$${product.originalPrice!.toStringAsFixed(2)}'
                            : '\$${product.price.toStringAsFixed(2)}',
                        discount:
                            product.discount ??
                            '-${product.discountPercentage.toInt()}%',
                        product: product,
                        showWishlistIcon: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsWrapper(product: product),
                            ),
                          );
                        },
                      );
                    },
                  ),
                )
              else if (state.flashSaleError != null)
                SizedBox(
                  height: 200,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: ColorManager.error,
                          size: AppSize.s32,
                        ),
                        const SizedBox(height: AppSize.s8),
                        Text(
                          'Failed to load flash sale',
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.error,
                          ),
                        ),
                        const SizedBox(height: AppSize.s8),
                        TextButton(
                          onPressed: () {
                            context
                                .read<ProductsCubit>()
                                .getFlashSaleProducts();
                          },
                          child: Text(
                            'Retry',
                            style: getMediumStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                const SizedBox(height: 200),
            ],
          );
        }
        // Default fallback
        return const SizedBox(height: 200);
      },
    );
  }

  Widget _buildMostPopular() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Most Popular',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            Row(
              children: [
                Text(
                  'See All',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primary,
                  ),
                ),
                const SizedBox(width: AppSize.s4),
                Icon(
                  Icons.arrow_forward_ios,
                  size: AppSize.s12,
                  color: ColorManager.primary,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) {
              final colors = [
                Colors.pink,
                Colors.brown,
                Colors.orange,
                Colors.red,
              ];
              final prices = ['\$750', '\$750', '\$750', '\$750'];
              final badges = ['New', 'Sale', 'Hot', ''];
              return Container(
                width: 150,
                margin: EdgeInsets.only(right: AppSize.s12),
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius: BorderRadius.circular(AppSize.s12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 150,
                          decoration: BoxDecoration(
                            color: colors[index].withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSize.s12),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.shopping_bag,
                              color: colors[index],
                              size: AppSize.s40,
                            ),
                          ),
                        ),
                        if (badges[index].isNotEmpty)
                          Positioned(
                            top: AppSize.s8,
                            left: AppSize.s8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p8,
                                vertical: 4.0,
                              ),
                              decoration: BoxDecoration(
                                color: badges[index] == 'Sale'
                                    ? Colors.red
                                    : ColorManager.primary,
                                borderRadius: BorderRadius.circular(
                                  AppSize.s12,
                                ),
                              ),
                              child: Text(
                                badges[index],
                                style: getBoldStyle(
                                  fontSize: FontSize.s12,
                                  color: ColorManager.white,
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          top: AppSize.s8,
                          right: AppSize.s8,
                          child: Icon(
                            Icons.favorite_border,
                            color: ColorManager.grey,
                            size: AppSize.s20,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppPadding.p12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            prices[index],
                            style: getBoldStyle(
                              fontSize: FontSize.s16,
                              color: ColorManager.black,
                            ),
                          ),
                          const SizedBox(height: AppSize.s4),
                          Row(
                            children: List.generate(5, (starIndex) {
                              return Icon(
                                starIndex < 4 ? Icons.star : Icons.star_border,
                                color: Colors.orange,
                                size: AppSize.s12,
                              );
                            }),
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
    );
  }

  Widget _buildJustForYou() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Just For You',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(width: AppSize.s8),
            Icon(Icons.star, color: Colors.orange, size: AppSize.s20),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: AppSize.s12,
          mainAxisSpacing: AppSize.s12,
          childAspectRatio: 0.75,
          children: List.generate(6, (index) {
            final colors = [
              Colors.pink,
              Colors.blue,
              Colors.purple,
              Colors.orange,
              Colors.green,
              Colors.red,
            ];
            return Container(
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(AppSize.s12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors[index % colors.length].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppSize.s12),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.shopping_bag,
                          color: colors[index % colors.length],
                          size: AppSize.s32,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppPadding.p12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lorem ipsum dolor sit',
                          style: getMediumStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.black,
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: AppSize.s4),
                        Text(
                          '\$17.00',
                          style: getBoldStyle(
                            fontSize: FontSize.s16,
                            color: ColorManager.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  void _navigateToAllCategories(BuildContext context) {
    Navigator.pushNamed(context, '/all-categories');
  }

  void _navigateToTopProducts(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/all-products',
      arguments: {
        'productType': ProductType.topProducts,
        'customTitle': 'Top Products',
      },
    );
  }

  void _navigateToNewProducts(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/all-products',
      arguments: {
        'productType': ProductType.newProducts,
        'customTitle': 'New Items',
      },
    );
  }

  void _navigateToFlashSale(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/all-products',
      arguments: {
        'productType': ProductType.flashSale,
        'customTitle': 'Flash Sale',
      },
    );
  }

  void _navigateToAllProducts(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/all-products',
      arguments: {
        'productType': ProductType.allProducts,
        'customTitle': 'All Products',
      },
    );
  }
}
