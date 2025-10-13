import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/presentation/common/widgets/widgets.dart';
import 'package:eshop/presentation/register/bloc/cubit/register_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/routes_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RegisterCubit>(),
      child: const _RegisterViewBody(),
    );
  }
}

class _RegisterViewBody extends StatefulWidget {
  const _RegisterViewBody();

  @override
  State<_RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<_RegisterViewBody> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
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
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(StringsManager.registerSuccess),
                backgroundColor: ColorManager.primary,
              ),
            );
          }
          // Navigate to main view after successful registration
          Future.delayed(const Duration(milliseconds: 500), () {
            if (context.mounted && mounted) {
              Navigator.of(context).pushReplacementNamed(Routes.mainRoute);
            }
          });
        } else if (state is RegisterFailure) {
          if (mounted) {
            _showErrorDialog(context, state.message);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorManager.white,
          body: Stack(
            children: [
              // Background decorative circles
              const BackgroundDecoration(),
              // Main content
              _buildMainContent(context, state),
              // Loading overlay
              if (state is RegisterLoading)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMainContent(BuildContext context, RegisterState state) {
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
          _buildRegisterForm(state),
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

  Widget _buildRegisterForm(RegisterState state) {
    return Column(
      children: [
        _buildFirstNameTextField(),
        const SizedBox(height: AppSize.s20),
        _buildLastNameTextField(),
        const SizedBox(height: AppSize.s20),
        _buildEmailTextField(),
        const SizedBox(height: AppSize.s20),
        _buildPasswordTextField(state),
        const SizedBox(height: AppSize.s32),
        _buildNextButton(state),
        const SizedBox(height: AppSize.s8),
        _buildLoginOption(),
        const SizedBox(height: AppSize.s24),
        const OrDivider(),
        const SizedBox(height: AppSize.s24),
        GoogleSignInButton(onPressed: _handleGoogleSignIn),
      ],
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
        onChanged: (value) => context.read<RegisterCubit>().updateEmail(value),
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
      ),
    );
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_your_email'.tr();
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'please_enter_valid_email'.tr();
    }
    return null;
  }

  Widget _buildPasswordTextField(RegisterState state) {
    final cubit = context.read<RegisterCubit>();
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
        onChanged: (value) => cubit.updatePassword(value),
        obscureText: !cubit.isPasswordVisible,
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
          suffixIcon: IconButton(
            icon: Icon(
              cubit.isPasswordVisible ? Icons.visibility : Icons.visibility_off,
              color: ColorManager.grey,
            ),
            onPressed: () => cubit.togglePasswordVisibility(),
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
      ),
    );
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_your_password'.tr();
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
        onChanged: (value) =>
            context.read<RegisterCubit>().updateFirstName(value),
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
      ),
    );
  }

  String? firstNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_your_first_name'.tr();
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
        onChanged: (value) =>
            context.read<RegisterCubit>().updateLastName(value),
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
      ),
    );
  }

  String? lastNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_your_last_name'.tr();
    }
    if (value.length < 2) {
      return 'Last name must be at least 2 characters';
    }
    return null;
  }

  Widget _buildNextButton(RegisterState state) {
    final cubit = context.read<RegisterCubit>();
    final isFormValid = state is RegisterFormChanged
        ? state.isFormValid
        : false;
    final isLoading = state is RegisterLoading;

    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: ElevatedButton(
        onPressed: (isFormValid && !isLoading)
            ? () {
                FocusScope.of(context).unfocus();
                cubit.register();
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          foregroundColor: ColorManager.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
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

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
          backgroundColor: ColorManager.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Error icon
              SizedBox(
                width: 60,
                height: 60,
                child: Stack(
                  children: [
                    // Outer pink/red circle
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: ColorManager.error.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                    ),
                    // Inner white circle
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    // Exclamation mark icon
                    Positioned.fill(
                      child: Icon(
                        Icons.priority_high,
                        color: ColorManager.error,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSize.s20),
              // Error message
              Text(
                message,
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSize.s8),
              Text(
                "Please, try later.",
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.darkGrey,
                ),
              ),
              const SizedBox(height: AppSize.s24),
              // Okay button
              SizedBox(
                width: double.infinity,
                height: AppSize.s48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.black,
                    foregroundColor: ColorManager.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSize.s24),
                    ),
                  ),
                  child: Text(
                    "Okay",
                    style: getSemiBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
