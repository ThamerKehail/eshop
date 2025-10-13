import 'package:eshop/app/di.dart';
import 'package:eshop/presentation/common/widgets/widgets.dart';
import 'package:eshop/presentation/login/bloc/cubit/login_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/routes_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: const _LoginViewBody(),
    );
  }
}

class _LoginViewBody extends StatefulWidget {
  const _LoginViewBody();

  @override
  State<_LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<_LoginViewBody> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(StringsManager.loginSuccess),
                backgroundColor: ColorManager.primary,
              ),
            );
          }
          // Navigate to main view after successful login
          Future.delayed(const Duration(milliseconds: 500), () {
            if (context.mounted && mounted) {
              Navigator.of(context).pushReplacementNamed(Routes.mainRoute);
            }
          });
        } else if (state is LoginFailure) {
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
              if (state is LoginLoading)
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

  Widget _buildMainContent(BuildContext context, LoginState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(flex: 2),
          _buildTitle(),
          const SizedBox(height: AppSize.s8),
          _buildSubtitle(),
          const SizedBox(height: AppSize.s40),
          _buildLoginForm(state),
          const Spacer(flex: 3),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      StringsManager.login,
      style: getBoldStyle(fontSize: FontSize.s52, color: ColorManager.black),
    );
  }

  Widget _buildSubtitle() {
    return Row(
      children: [
        Text(
          StringsManager.welcomeBack,
          style: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.darkGrey,
          ),
        ),
        const SizedBox(width: AppSize.s8),
        Text(StringsManager.heart, style: TextStyle(fontSize: FontSize.s16)),
      ],
    );
  }

  Widget _buildLoginForm(LoginState state) {
    return Column(
      children: [
        _buildEmailTextField(),
        const SizedBox(height: AppSize.s20),
        _buildPasswordTextField(state),
        const SizedBox(height: AppSize.s32),
        _buildLoginButton(state),
        _buildRegisterAndForgotPasswordButtons(),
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
        onChanged: (value) => context.read<LoginCubit>().updateEmail(value),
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

  Widget _buildPasswordTextField(LoginState state) {
    final cubit = context.read<LoginCubit>();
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

  Widget _buildLoginButton(LoginState state) {
    final cubit = context.read<LoginCubit>();
    final isFormValid = state is LoginFormChanged ? state.isFormValid : false;
    final isLoading = state is LoginLoading;

    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: ElevatedButton(
        onPressed: (isFormValid && !isLoading)
            ? () {
                FocusScope.of(context).unfocus();
                cubit.login();
              }
            : null,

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
                StringsManager.login,
                style: getSemiBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.white,
                ),
              ),
      ),
    );
  }

  Widget _buildRegisterAndForgotPasswordButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () {
            // Navigate to the registration screen
            Navigator.of(context).pushNamed(Routes.registerRoute);
          },
          child: Text(
            StringsManager.register,
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.darkGrey,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            // Navigate to the forgot password screen
            Navigator.of(context).pushNamed(Routes.forgotPasswordRoute);
          },
          child: Text(
            StringsManager.forgotPassword,
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.darkGrey,
            ),
          ),
        ),
      ],
    );
  }

  void _handleGoogleSignIn() {
    // TODO: Implement Google Sign-In logic here
    // For now, just show a snackbar
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Google Sign-In clicked'),
          backgroundColor: ColorManager.primary,
        ),
      );
    }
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
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: ColorManager.error.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.error_outline,
                  color: ColorManager.error,
                  size: 30,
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
