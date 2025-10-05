import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

/// Reusable OR divider widget with text
/// Used to separate different sign-in methods
class OrDivider extends StatelessWidget {
  final String text;

  const OrDivider({super.key, this.text = StringsManager.orContinueWith});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: ColorManager.grey, thickness: 1, height: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
          child: Text(
            text,
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: ColorManager.grey, thickness: 1, height: 1),
        ),
      ],
    );
  }
}
