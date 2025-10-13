import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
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
    final cubit = context.read<HomeCubit>();
    cubit.initializeCarousel();
    context.read<CategoryCubit>().getCategories();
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
                _buildMostPopular(),
                const SizedBox(height: AppSize.s24),
                _buildJustForYou(),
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
          'shop'.tr(),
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
      margin: const EdgeInsets.only(right: AppSize.s12),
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
                    : ColorManager.grey.withOpacity(0.3),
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
        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoryError) {
              return Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: ColorManager.error,
                      size: AppSize.s48,
                    ),
                    const SizedBox(height: AppSize.s8),
                    Text(
                      state.message,
                      style: getRegularStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.error,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSize.s8),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CategoryCubit>().getCategories();
                      },
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is CategoryLoaded) {
              final categories = state.categories;
              if (categories.isEmpty) {
                return Center(
                  child: Text(
                    'No categories available',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.grey,
                    ),
                  ),
                );
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: AppSize.s12,
                  mainAxisSpacing: AppSize.s12,
                ),
                itemCount: categories.length > 8 ? 8 : categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final colors = [
                    Colors.orange,
                    Colors.red,
                    Colors.pink,
                    Colors.purple,
                    Colors.brown,
                    Colors.green,
                    Colors.blue,
                    Colors.teal,
                  ];
                  return _buildCategoryCard(
                    category.name,
                    colors[index % colors.length],
                    '${(index + 1) * 25}', // Mock product count
                  );
                },
              );
            } else {
              // Fallback to static categories
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                crossAxisSpacing: AppSize.s12,
                mainAxisSpacing: AppSize.s12,
                children: [
                  _buildCategoryCard('Clothing', Colors.orange, '109'),
                  _buildCategoryCard('Shoes', Colors.red, '530'),
                  _buildCategoryCard('Bags', Colors.pink, '87'),
                  _buildCategoryCard('Lingerie', Colors.purple, '218'),
                  _buildCategoryCard('Watch', Colors.brown, '248'),
                  _buildCategoryCard('Hoodies', Colors.green, '218'),
                ],
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildCategoryCard(String title, Color color, String count) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.s12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: AppSize.s40,
            height: AppSize.s40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppSize.s8),
            ),
            child: Icon(
              Icons.category,
              color: ColorManager.white,
              size: AppSize.s20,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            title,
            style: getMediumStyle(
              fontSize: FontSize.s12,
              color: ColorManager.black,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            count,
            style: getRegularStyle(
              fontSize: FontSize.s12,
              color: ColorManager.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProducts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Top Products',
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s16),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                width: 60,
                margin: EdgeInsets.only(right: AppSize.s12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.shopping_bag,
                    color: ColorManager.primary,
                    size: AppSize.s24,
                  ),
                ),
              );
            },
          ),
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
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              final colors = [Colors.blue, Colors.red, Colors.cyan];
              final prices = ['\$17.00', '\$32.00', '\$21.00'];
              return Container(
                width: 140,
                margin: EdgeInsets.only(right: AppSize.s12),
                decoration: BoxDecoration(
                  color: colors[index].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSize.s12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: colors[index].withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppSize.s12),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.shopping_bag,
                            color: colors[index],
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
                            prices[index],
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
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFlashSale() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Flash Sale',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: AppSize.s16,
                  color: ColorManager.primary,
                ),
                const SizedBox(width: AppSize.s4),
                Text(
                  '00:36:58',
                  style: getMediumStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: AppSize.s12,
          mainAxisSpacing: AppSize.s12,
          childAspectRatio: 0.8,
          children: List.generate(6, (index) {
            final colors = [
              Colors.pink,
              Colors.yellow,
              Colors.purple,
              Colors.orange,
              Colors.green,
              Colors.blue,
            ];
            final discounts = ['50%', '30%', '25%', '40%', '35%', '20%'];
            return Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: colors[index % colors.length].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSize.s12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors[index % colors.length].withOpacity(
                              0.2,
                            ),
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
                        padding: const EdgeInsets.all(AppPadding.p8),
                        child: Text(
                          'Lorem ipsum',
                          style: getMediumStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: AppSize.s8,
                  right: AppSize.s8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p8,
                      vertical: 4.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(AppSize.s12),
                    ),
                    child: Text(
                      '-${discounts[index]}',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ],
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
}
