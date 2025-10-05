import 'dart:async';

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
  _startDelay() {
    Timer(const Duration(seconds: 3), _goNext);
  }
  _goNext() {
    Navigator.pushReplacementNamed(context, Routes.loginRoute);
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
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
