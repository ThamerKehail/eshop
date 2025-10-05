import 'package:eshop/presentation/main/bloc/cubit/main_cubit.dart';
import 'package:eshop/presentation/main/pages/cart_page.dart';
import 'package:eshop/presentation/home/cubit/home_cubit.dart';
import 'package:eshop/presentation/home/view/home_page.dart';
import 'package:eshop/presentation/main/pages/profile_page.dart';
import 'package:eshop/presentation/main/pages/wishlist_page.dart';
import 'package:eshop/presentation/resources/assets_manager.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  List<Widget> get _pages => [
    BlocProvider(create: (context) => HomeCubit(), child: const HomePage()),
    const WishlistPage(),
    const CartPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        int currentIndex = 0;

        if (state is MainLoaded) {
          currentIndex = state.currentIndex;
        }

        return Scaffold(
          body: IndexedStack(index: currentIndex, children: _pages),
          bottomNavigationBar: _buildBottomNavigationBar(context, currentIndex),
        );
      },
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
            icon: SvgPicture.asset(AssetsManager.wishlist),
            activeIcon: SvgPicture.asset(AssetsManager.wishlistActive),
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
}
