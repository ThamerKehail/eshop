import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:flutter/material.dart';

/// Reusable background decoration with gradient circles
/// Used in login, register, and other auth screens
class BackgroundDecoration extends StatelessWidget {
  const BackgroundDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Top large blue circle
        Positioned(
          top: -100,
          left: -50,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: ColorManager.primary,
              shape: BoxShape.circle,
            ),
          ),
        ),
        // Top right purple gradient circle
        Positioned(
          top: -50,
          right: -100,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  ColorManager.primary.withOpacity(0.3),
                  ColorManager.secondPrimary.withOpacity(0.2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
            ),
          ),
        ),
        // Bottom right blue circle
        Positioned(
          bottom: -50,
          right: -80,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: ColorManager.primary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
