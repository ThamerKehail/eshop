import 'dart:async';

import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/app/localization_helper.dart';
import 'package:eshop/presentation/resources/assets_manager.dart';
import 'package:eshop/presentation/resources/routes_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  bool _localizationInitialized = false;

  _startDelay() {
    Timer(const Duration(seconds: 3), _goNext);
  }

  _goNext() async {
    if (!mounted) return;

    try {
      // Get AppPrefs from dependency injection
      final AppPrefs appPrefs = sl<AppPrefs>();

      // Check if user is logged in
      bool isLoggedIn = await appPrefs.isUserLoggedIn();

      if (!mounted) return;

      if (isLoggedIn) {
        // User is logged in, navigate to main route
        Navigator.pushReplacementNamed(context, Routes.mainRoute);
      } else {
        // User is not logged in, navigate to login route
        Navigator.pushReplacementNamed(context, Routes.loginRoute);
      }
    } catch (e) {
      if (!mounted) return;
      // If there's an error, default to login route
      Navigator.pushReplacementNamed(context, Routes.loginRoute);
    }
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_localizationInitialized) {
      _localizationInitialized = true;
      // Initialize locale based on device locale after dependencies are available
      WidgetsBinding.instance.addPostFrameCallback((_) {
        LocalizationHelper.initializeLocale(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: AppSize.s10,
          shape: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.p36),
            child: SvgPicture.asset(AssetsManager.logo),
          ),
        ),
      ),
    );
  }
}
