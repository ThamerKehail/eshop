import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class SeeAllButton extends StatelessWidget {
  const SeeAllButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'See All',
          style: getBoldStyle(
            fontSize: FontSize.s15,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(width: AppSize.s8),
        Container(
          width: AppSize.s30,
          height: AppSize.s30,
          decoration: BoxDecoration(
            color: ColorManager.primary,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              Icons.arrow_forward,
              size: AppSize.s18,
              color: ColorManager.white,
            ),
          ),
        ),
      ],
    );
  }
}
