import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p24),
          child: Column(
            children: [
              _buildProfileHeader(),
              const SizedBox(height: AppSize.s32),
              _buildProfileOptions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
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
          'John Doe',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s4),
        Text(
          'john.doe@example.com',
          style: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.darkGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileOptions() {
    return Expanded(
      child: ListView(
        children: [
          _buildProfileOption(
            icon: Icons.person_outline,
            title: 'Edit Profile',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.shopping_bag_outlined,
            title: 'My Orders',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.favorite_outline,
            title: 'Wishlist',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.location_on_outlined,
            title: 'Addresses',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.payment_outlined,
            title: 'Payment Methods',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.help_outline,
            title: 'Help & Support',
            onTap: () {},
          ),
          _buildProfileOption(
            icon: Icons.info_outline,
            title: 'About',
            onTap: () {},
          ),
          const SizedBox(height: AppSize.s24),
          _buildLogoutButton(),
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

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s56,
      child: OutlinedButton(
        onPressed: () {
          // Handle logout
        },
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
              'Logout',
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
}
