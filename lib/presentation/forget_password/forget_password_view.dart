import 'package:eshop/presentation/common/widgets/widgets.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Stack(
        children: [
          // Background decorative circles
          const BackgroundDecoration(),
          // Main content
          _buildMainContent(context),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(flex: 2),
          _buildBackButton(),
          const SizedBox(height: AppSize.s24),
          _buildTitle(),
          const SizedBox(height: AppSize.s8),
          _buildSubtitle(),
          const SizedBox(height: AppSize.s40),
          _buildResetPasswordForm(),
          const Spacer(flex: 3),
        ],
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p12),
        decoration: BoxDecoration(
          color: ColorManager.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: ColorManager.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          color: ColorManager.darkGrey,
          size: AppSize.s20,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      StringsManager.forgetPassword,
      style: getBoldStyle(fontSize: FontSize.s52, color: ColorManager.black),
    );
  }

  Widget _buildSubtitle() {
    return Row(
      children: [
        Flexible(
          child: Text(
            StringsManager.resetPasswordMessage,
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.darkGrey,
            ),
          ),
        ),
        const SizedBox(width: AppSize.s8),
        Text(StringsManager.mailIcon, style: TextStyle(fontSize: FontSize.s24)),
      ],
    );
  }

  Widget _buildResetPasswordForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildEmailTextField(),
          const SizedBox(height: AppSize.s32),
          _buildSendResetLinkButton(),
        ],
      ),
    );
  }

  Widget _buildEmailTextField() {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.extraLightGrey,
        borderRadius: BorderRadius.circular(AppSize.s12),
        boxShadow: [
          BoxShadow(
            color: ColorManager.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        style: getRegularStyle(
          fontSize: FontSize.s16,
          color: ColorManager.black,
        ),
        decoration: InputDecoration(
          hintText: StringsManager.email,
          hintStyle: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.textLightGrey,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: ColorManager.extraLightGrey,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p20,
            vertical: AppPadding.p18,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(AppPadding.p16),
            child: Icon(
              Icons.email_outlined,
              color: ColorManager.textLightGrey,
              size: AppSize.s20,
            ),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your email';
          }
          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSendResetLinkButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: ElevatedButton(
        onPressed: _isLoading
            ? null
            : () {
                if (_formKey.currentState!.validate()) {
                  _handleSendResetLink();
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          foregroundColor: ColorManager.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
        ),
        child: _isLoading
            ? SizedBox(
                height: AppSize.s20,
                width: AppSize.s20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(ColorManager.white),
                ),
              )
            : Text(
                StringsManager.sendResetLink,
                style: getSemiBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.white,
                ),
              ),
      ),
    );
  }

  void _handleSendResetLink() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Show success message
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reset link sent to ${_emailController.text}'),
          backgroundColor: ColorManager.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
          ),
        ),
      );
    }
  }

  void _handleGoogleSignIn() {
    // TODO: Implement Google Sign-In logic here
    // For now, just show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Google Sign-In clicked'),
        backgroundColor: ColorManager.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
      ),
    );
  }
}
