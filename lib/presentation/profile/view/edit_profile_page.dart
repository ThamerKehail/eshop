import 'package:eshop/app/di.dart';
import 'package:eshop/domain/models/user_profile.dart';
import 'package:eshop/presentation/profile/cubit/profile_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';

import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfilePage extends StatefulWidget {
  final UserProfile userProfile;

  const EditProfilePage({super.key, required this.userProfile});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.userProfile.name;
    _emailController.text = widget.userProfile.email;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>(),
      child: Scaffold(
        backgroundColor: ColorManager.white,
        appBar: AppBar(
          title: Text(
            'Edit Profile',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          backgroundColor: ColorManager.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.arrow_back_ios, color: ColorManager.black),
          ),
        ),
        body: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileLoaded) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Profile updated successfully!'),
                    backgroundColor: ColorManager.primary,
                  ),
                );
                Navigator.of(context).pop(state.userProfile);
              }
            } else if (state is ProfileError) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: ColorManager.error,
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppPadding.p24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileAvatar(),
                  const SizedBox(height: AppSize.s32),
                  _buildEditForm(),
                  const SizedBox(height: AppSize.s32),
                  _buildSaveButton(context, state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: AppSize.s60,
            backgroundColor: ColorManager.primary.withOpacity(0.1),
            child: Text(
              widget.userProfile.name.isNotEmpty
                  ? widget.userProfile.name[0].toUpperCase()
                  : 'U',
              style: getBoldStyle(
                fontSize: FontSize.s28,
                color: ColorManager.primary,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(AppPadding.p8),
              decoration: BoxDecoration(
                color: ColorManager.primary,
                shape: BoxShape.circle,
                border: Border.all(color: ColorManager.white, width: 2),
              ),
              child: Icon(
                Icons.edit,
                size: AppSize.s16,
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Name',
            style: getMediumStyle(
              fontSize: FontSize.s16,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: 'Enter your name',
              hintStyle: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.grey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.grey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.lightGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.primary, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.error),
              ),
              contentPadding: const EdgeInsets.all(AppPadding.p16),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Name is required';
              }
              if (value.trim().length < 2) {
                return 'Name must be at least 2 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSize.s20),
          Text(
            'Email',
            style: getMediumStyle(
              fontSize: FontSize.s16,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              hintStyle: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.grey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.grey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.lightGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.primary, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
                borderSide: BorderSide(color: ColorManager.error),
              ),
              contentPadding: const EdgeInsets.all(AppPadding.p16),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Email is required';
              }
              if (!RegExp(
                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
              ).hasMatch(value.trim())) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context, ProfileState state) {
    final isLoading = state is ProfileLoading;

    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: ElevatedButton(
        onPressed: isLoading ? null : () => _saveProfile(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          foregroundColor: ColorManager.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
          disabledBackgroundColor: ColorManager.grey,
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
                'Save Changes',
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
      ),
    );
  }

  void _saveProfile(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();

      context.read<ProfileCubit>().updateUserProfile(
        widget.userProfile.id,
        name,
        email,
      );
    }
  }
}
