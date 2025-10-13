import 'package:eshop/app/app_prefs.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/app/localization_helper.dart';
import 'package:eshop/presentation/profile/cubit/profile_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/routes_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>()..getUserProfile(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.p24),
            child: Column(
              children: [
                _buildProfileHeader(),
                const SizedBox(height: AppSize.s32),
                _buildProfileOptions(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoaded) {
          final user = state.userProfile;
          return Column(
            children: [
              CircleAvatar(
                radius: AppSize.s50,
                backgroundColor: ColorManager.primary.withOpacity(0.1),
                child: Text(
                  user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                  style: getBoldStyle(
                    fontSize: FontSize.s28,
                    color: ColorManager.primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSize.s16),
              Text(
                user.name,
                style: getBoldStyle(
                  fontSize: FontSize.s24,
                  color: ColorManager.black,
                ),
              ),
              const SizedBox(height: AppSize.s4),
              Text(
                user.email,
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.darkGrey,
                ),
              ),
              const SizedBox(height: AppSize.s8),
              Text(
                'Member since ${_formatDate(user.date)}',
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.grey,
                ),
              ),
            ],
          );
        } else if (state is ProfileLoading) {
          return Column(
            children: [
              CircleAvatar(
                radius: AppSize.s50,
                backgroundColor: ColorManager.primary.withOpacity(0.1),
                child: const CircularProgressIndicator(),
              ),
              const SizedBox(height: AppSize.s16),
              Text(
                'Loading...',
                style: getBoldStyle(
                  fontSize: FontSize.s24,
                  color: ColorManager.black,
                ),
              ),
            ],
          );
        } else if (state is ProfileError) {
          return Column(
            children: [
              CircleAvatar(
                radius: AppSize.s50,
                backgroundColor: ColorManager.error.withOpacity(0.1),
                child: Icon(
                  Icons.error_outline,
                  size: AppSize.s50,
                  color: ColorManager.error,
                ),
              ),
              const SizedBox(height: AppSize.s16),
              Text(
                'error_loading_profile'.tr(),
                style: getBoldStyle(
                  fontSize: FontSize.s20,
                  color: ColorManager.error,
                ),
              ),
              const SizedBox(height: AppSize.s8),
              TextButton(
                onPressed: () {
                  context.read<ProfileCubit>().getUserProfile();
                },
                child: Text(
                  'retry'.tr(),
                  style: getMediumStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.primary,
                  ),
                ),
              ),
            ],
          );
        }

        // Default/initial state
        return Column(
          children: [
            CircleAvatar(
              radius: AppSize.s50,
              backgroundColor: ColorManager.primary.withOpacity(0.1),
              child: Icon(
                Icons.person,
                size: AppSize.s50,
                color: ColorManager.primary,
              ),
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'user_profile'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.black,
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference < 30) {
      return '${difference} days ago';
    } else if (difference < 365) {
      final months = (difference / 30).floor();
      return '${months} month${months > 1 ? 's' : ''} ago';
    } else {
      final years = (difference / 365).floor();
      return '${years} year${years > 1 ? 's' : ''} ago';
    }
  }

  Widget _buildProfileOptions(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              return _buildProfileOption(
                icon: Icons.person_outline,
                title: 'edit_profile'.tr(),
                onTap: () async {
                  if (state is ProfileLoaded) {
                    final result = await Navigator.of(context).pushNamed(
                      Routes.editProfileRoute,
                      arguments: state.userProfile,
                    );
                    // If profile was updated, refresh the data
                    if (result != null && mounted) {
                      context.read<ProfileCubit>().getUserProfile();
                    }
                  }
                },
              );
            },
          ),
          _buildProfileOption(
            icon: Icons.shopping_bag_outlined,
            title: 'my_orders'.tr(),
            onTap: () {
              Navigator.of(context).pushNamed(Routes.myOrdersRoute);
            },
          ),
          _buildProfileOption(
            icon: Icons.favorite_outline,
            title: 'favorites'.tr(),
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.location_on_outlined,
            title: 'addresses'.tr(),
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.payment_outlined,
            title: 'payment_methods'.tr(),
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.notifications_outlined,
            title: 'notifications'.tr(),
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.help_outline,
            title: 'help_support'.tr(),
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.language_outlined,
            title:
                '${'language'.tr()}: ${LocalizationHelper.getCurrentLanguageName(context)}',
            onTap: () async {
              await LocalizationHelper.toggleLanguage(context);
              setState(() {}); // Refresh UI after language change
            },
          ),
          _buildProfileOption(
            icon: Icons.info_outline,
            title: 'about'.tr(),
            onTap: () {},
          ),
          const SizedBox(height: AppSize.s24),
          _buildLogoutButton(context),
        ],
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s12),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(AppPadding.p8),
          decoration: BoxDecoration(
            color: ColorManager.extraLightGrey,
            borderRadius: BorderRadius.circular(AppSize.s8),
          ),
          child: Icon(icon, color: ColorManager.darkGrey, size: AppSize.s20),
        ),
        title: Text(
          title,
          style: getMediumStyle(
            fontSize: FontSize.s16,
            color: ColorManager.black,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: ColorManager.textLightGrey,
          size: AppSize.s16,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p16,
          vertical: AppPadding.p8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
        tileColor: ColorManager.white,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: OutlinedButton(
        onPressed: () => _showLogoutDialog(context),
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorManager.error,
          side: BorderSide(color: ColorManager.error),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, color: ColorManager.error, size: AppSize.s20),
            const SizedBox(width: AppSize.s8),
            Text(
              'logout'.tr(),
              style: getSemiBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.error,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s16),
          ),
          backgroundColor: ColorManager.white,
          title: Text(
            'logout'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          content: Text(
            'are_you_sure_logout'.tr(),
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.darkGrey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(
                'cancel'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.darkGrey,
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                await _performLogout(context);
              },
              child: Text(
                'logout'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.error,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _performLogout(BuildContext context) async {
    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // Get AppPrefs and clear user data
      final AppPrefs appPrefs = sl<AppPrefs>();
      await appPrefs.setUserLoggedOut();
      await appPrefs.clear();

      // Hide loading indicator
      Navigator.of(context).pop();

      // Navigate to login screen and clear navigation stack
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(Routes.loginRoute, (route) => false);
    } catch (e) {
      // Hide loading indicator
      Navigator.of(context).pop();

      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: ${e.toString()}'),
          backgroundColor: ColorManager.error,
        ),
      );
    }
  }
}
