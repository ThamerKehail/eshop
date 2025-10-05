import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

/// Reusable Google Sign-In button widget
/// Used in login, register, and other auth screens
class GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: ColorManager.white,
          foregroundColor: ColorManager.darkGrey,
          side: BorderSide(color: ColorManager.grey.withOpacity(0.3), width: 1),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: AppSize.s20,
                width: AppSize.s20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ColorManager.primary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildGoogleIcon(),
                  const SizedBox(width: AppSize.s12),
                  Text(
                    StringsManager.continueWithGoogle,
                    style: getSemiBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.darkGrey,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildGoogleIcon() {
    // Simple Google icon using Container with colors
    // In a real app, you'd use the official Google icon or SVG
    return Container(
      width: AppSize.s20,
      height: AppSize.s20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ColorManager.grey.withOpacity(0.3), width: 1),
      ),
      child: Center(
        child: Text(
          'G',
          style: getBoldStyle(
            fontSize: FontSize.s12,
            color: ColorManager.primary,
          ),
        ),
      ),
    );
  }
}
