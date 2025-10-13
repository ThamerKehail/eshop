import 'package:eshop/presentation/cart/view/cart_page.dart';
import 'package:eshop/presentation/main/bloc/cubit/main_cubit.dart';
import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
import 'package:eshop/presentation/products/cubit/products_cubit.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/home/view/home_page.dart';
import 'package:eshop/presentation/wishlist/pages/wishlist_view_page.dart';
import 'package:eshop/presentation/main/pages/profile_page.dart';
import 'package:eshop/presentation/resources/assets_manager.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  List<Widget> get _pages => [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<HomeCubit>()),
        BlocProvider(create: (context) => sl<CategoryCubit>()),
        BlocProvider(create: (context) => sl<ProductsCubit>()),
      ],
      child: const HomePage(),
    ),
    const WishlistViewPage(),
    const CartPageWrapper(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<WishlistCubit>(),
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          int currentIndex = 0;

          if (state is MainLoaded) {
            currentIndex = state.currentIndex;
          }

          return Scaffold(
            body: IndexedStack(index: currentIndex, children: _pages),
            bottomNavigationBar: _buildBottomNavigationBar(
              context,
              currentIndex,
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context, int currentIndex) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withValues(alpha: .1),
            blurRadius: 1,
            spreadRadius: 0,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          context.read<MainCubit>().updateIndex(index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorManager.white,
        selectedItemColor: ColorManager.black,
        unselectedItemColor: ColorManager.primary,
        selectedLabelStyle: getSemiBoldStyle(
          fontSize: FontSize.s12,
          color: ColorManager.primary,
        ),
        unselectedLabelStyle: getRegularStyle(
          fontSize: FontSize.s12,
          color: ColorManager.textLightGrey,
        ),
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AssetsManager.home),
            activeIcon: SvgPicture.asset(AssetsManager.homeActive),
            label: StringsManager.empty,
          ),
          BottomNavigationBarItem(
            icon: BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, state) {
                int count = 0;
                if (state is WishlistLoaded) {
                  count = state.wishlistItems.length;
                }
                return _buildWishlistIcon(count, false);
              },
            ),
            activeIcon: BlocBuilder<WishlistCubit, WishlistState>(
              builder: (context, state) {
                int count = 0;
                if (state is WishlistLoaded) {
                  count = state.wishlistItems.length;
                }
                return _buildWishlistIcon(count, true);
              },
            ),
            label: StringsManager.empty,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AssetsManager.cart),
            activeIcon: SvgPicture.asset(AssetsManager.cartActive),
            label: StringsManager.empty,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AssetsManager.profile),
            activeIcon: SvgPicture.asset(AssetsManager.profileActive),
            label: StringsManager.empty,
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistIcon(int count, bool isActive) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        isActive
            ? SvgPicture.asset(AssetsManager.wishlistActive)
            : SvgPicture.asset(AssetsManager.wishlist),
        if (count > 0)
          Positioned(
            right: -5,
            top: -6,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
