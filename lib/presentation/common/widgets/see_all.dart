import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class SeeAllButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;

  const SeeAllButton({super.key, this.onPressed, this.text});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Row(
        children: [
          Text(
            text ?? 'see_all'.tr(),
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
      ),
    );
  }
}
