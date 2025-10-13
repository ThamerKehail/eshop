import 'package:eshop/app/di.dart';
import 'package:eshop/presentation/forget_password/forget_password_view.dart';
import 'package:eshop/presentation/login/view/login_view.dart';
import 'package:eshop/presentation/main/view/main_view.dart';
import 'package:eshop/presentation/register/view/register_view.dart';
import 'package:eshop/presentation/category/pages/all_categories_page.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
import 'package:eshop/presentation/products/pages/all_products_page.dart';
import 'package:eshop/presentation/products/cubit/products_cubit.dart';
import 'package:eshop/presentation/common/cubit/wishlist_cubit.dart';
import 'package:eshop/presentation/checkout/view/checkout_page.dart';
import 'package:eshop/presentation/checkout/cubit/checkout_cubit.dart';
import 'package:eshop/presentation/orders/view/my_orders_page.dart';
import 'package:eshop/presentation/profile/view/edit_profile_page.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/splash/splash/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/main/bloc/cubit/main_cubit.dart';

class Routes {
  static const String splashRoute = '/';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String forgotPasswordRoute = '/forgot-password';
  static const String homeRoute = '/home';
  static const String mainRoute = '/main';
  static const String allCategoriesRoute = '/all-categories';
  static const String allProductsRoute = '/all-products';
  static const String checkoutRoute = '/checkout';
  static const String myOrdersRoute = '/my-orders';
  static const String editProfileRoute = '/edit-profile';
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case Routes.registerRoute:
        return MaterialPageRoute(builder: (_) => const RegisterView());
      case Routes.forgotPasswordRoute:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordView());
      case Routes.mainRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => MainCubit(),
            child: const MainView(),
          ),
        );
      case Routes.allCategoriesRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<CategoryCubit>(),
            child: const AllCategoriesPage(),
          ),
        );
      case Routes.allProductsRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        final productType =
            args?['productType'] as ProductType? ?? ProductType.allProducts;
        final customTitle = args?['customTitle'] as String?;
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => sl<ProductsCubit>()),
              BlocProvider.value(value: sl<WishlistCubit>()),
            ],
            child: AllProductsPage(
              productType: productType,
              customTitle: customTitle,
            ),
          ),
        );
      case Routes.checkoutRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        final totalAmount = args?['totalAmount'] as double? ?? 0.0;
        final totalItems = args?['totalItems'] as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => sl<CheckoutCubit>(),
            child: CheckoutPage(
              totalAmount: totalAmount,
              totalItems: totalItems,
            ),
          ),
        );
      case Routes.myOrdersRoute:
        return MaterialPageRoute(builder: (_) => const MyOrdersPageWrapper());
      case Routes.editProfileRoute:
        final userProfile = settings.arguments as UserProfile;
        return MaterialPageRoute(
          builder: (_) => EditProfilePage(userProfile: userProfile),
        );
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text(StringsManager.noRouteFound)),
        body: const Center(child: Text(StringsManager.noRouteFound)),
      ),
    );
  }
}
