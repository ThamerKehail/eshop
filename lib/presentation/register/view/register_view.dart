import 'package:eshop/presentation/common/widgets/widgets.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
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
          const Spacer(flex: 4),
          _buildTitle(),
          const SizedBox(height: AppSize.s8),
          _buildSubtitle(),
          const SizedBox(height: AppSize.s32),
          _buildRegisterForm(),
          const Spacer(flex: 3),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      StringsManager.register,
      style: getBoldStyle(fontSize: FontSize.s52, color: ColorManager.black),
    );
  }

  Widget _buildSubtitle() {
    return Row(
      children: [
        Text(
          StringsManager.createAccount,
          style: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.darkGrey,
          ),
        ),
        const SizedBox(width: AppSize.s8),
        Text(StringsManager.sparkles, style: TextStyle(fontSize: FontSize.s16)),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildFirstNameTextField(),
          const SizedBox(height: AppSize.s20),
          _buildLastNameTextField(),
          const SizedBox(height: AppSize.s20),
          _buildEmailTextField(),
          const SizedBox(height: AppSize.s20),
          _buildPasswordTextField(),
          const SizedBox(height: AppSize.s32),
          _buildNextButton(),
          const SizedBox(height: AppSize.s8),
          _buildLoginOption(),
          const SizedBox(height: AppSize.s24),
          const OrDivider(),
          const SizedBox(height: AppSize.s24),
          GoogleSignInButton(onPressed: _handleGoogleSignIn),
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
        textCapitalization: TextCapitalization.none,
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
        ),
        validator: (value) {
          return emailValidator(value);
        },
      ),
    );
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  Widget _buildPasswordTextField() {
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
        controller: _passwordController,
        keyboardType: TextInputType.visiblePassword,
        textCapitalization: TextCapitalization.none,
        obscureText: true,
        style: getRegularStyle(
          fontSize: FontSize.s16,
          color: ColorManager.black,
        ),
        decoration: InputDecoration(
          hintText: StringsManager.password,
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
        ),
        validator: (value) {
          return passwordValidator(value);
        },
      ),
    );
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  Widget _buildFirstNameTextField() {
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
        controller: _firstNameController,
        keyboardType: TextInputType.text,
        textCapitalization: TextCapitalization.words,
        style: getRegularStyle(
          fontSize: FontSize.s16,
          color: ColorManager.black,
        ),
        decoration: InputDecoration(
          hintText: StringsManager.firstName,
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
        ),
        validator: (value) {
          return firstNameValidator(value);
        },
      ),
    );
  }

  String? firstNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your first name';
    }
    if (value.length < 2) {
      return 'First name must be at least 2 characters';
    }
    return null;
  }

  Widget _buildLastNameTextField() {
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
        controller: _lastNameController,
        keyboardType: TextInputType.text,
        textCapitalization: TextCapitalization.words,
        style: getRegularStyle(
          fontSize: FontSize.s16,
          color: ColorManager.black,
        ),
        decoration: InputDecoration(
          hintText: StringsManager.lastName,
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
        ),
        validator: (value) {
          return lastNameValidator(value);
        },
      ),
    );
  }

  String? lastNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your last name';
    }
    if (value.length < 2) {
      return 'Last name must be at least 2 characters';
    }
    return null;
  }

  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Handle register logic here
            _handleRegister();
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
        child: Text(
          StringsManager.next,
          style: getSemiBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.white,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginOption() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.darkGrey,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pop(); // Go back to login
          },
          child: Text(
            StringsManager.login,
            style: getSemiBoldStyle(
              fontSize: FontSize.s14,
              color: ColorManager.primary,
            ),
          ),
        ),
      ],
    );
  }

  void _handleRegister() {
    // TODO: Implement register logic here
    // For now, just show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Register: ${_firstNameController.text} ${_lastNameController.text}',
        ),
        backgroundColor: ColorManager.primary,
      ),
    );
  }

  void _handleGoogleSignIn() {
    // TODO: Implement Google Sign-In logic here
    // For now, just show a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Google Sign-In clicked'),
        backgroundColor: ColorManager.primary,
      ),
    );
  }
}
