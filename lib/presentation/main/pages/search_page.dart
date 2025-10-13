import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppPadding.p24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: AppSize.s24),
              _buildSearchBar(),
              const SizedBox(height: AppSize.s24),
              _buildRecentSearches(),
              const SizedBox(height: AppSize.s24),
              _buildPopularCategories(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Text(
      'Search',
      style: getBoldStyle(fontSize: FontSize.s28, color: ColorManager.black),
    );
  }

  Widget _buildSearchBar() {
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
      child: TextField(
        controller: _searchController,
        style: getRegularStyle(
          fontSize: FontSize.s16,
          color: ColorManager.black,
        ),
        decoration: InputDecoration(
          hintText: 'search_products'.tr(),
          hintStyle: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.textLightGrey,
          ),
          prefixIcon: Icon(Icons.search, color: ColorManager.textLightGrey),
          suffixIcon: Icon(
            Icons.filter_list,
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

  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Searches',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s12),
        Wrap(
          spacing: AppSize.s8,
          runSpacing: AppSize.s8,
          children: [
            _buildSearchChip('iPhone'),
            _buildSearchChip('Samsung'),
            _buildSearchChip('Headphones'),
            _buildSearchChip('Laptop'),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p16,
        vertical: AppPadding.p8,
      ),
      decoration: BoxDecoration(
        color: ColorManager.extraLightGrey,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.darkGrey,
            ),
          ),
          const SizedBox(width: AppSize.s8),
          Icon(
            Icons.close,
            size: AppSize.s16,
            color: ColorManager.textLightGrey,
          ),
        ],
      ),
    );
  }

  Widget _buildPopularCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Categories',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (context, index) {
            final categories = [
              'Electronics',
              'Fashion & Beauty',
              'Home & Garden',
              'Sports & Outdoors',
              'Books & Media',
            ];
            return _buildCategoryItem(categories[index]);
          },
        ),
      ],
    );
  }

  Widget _buildCategoryItem(String category) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s12),
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s12),
        border: Border.all(color: ColorManager.grey.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppPadding.p8),
            decoration: BoxDecoration(
              color: ColorManager.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSize.s8),
            ),
            child: Icon(
              Icons.category,
              color: ColorManager.primary,
              size: AppSize.s20,
            ),
          ),
          const SizedBox(width: AppSize.s16),
          Expanded(
            child: Text(
              category,
              style: getMediumStyle(
                fontSize: FontSize.s16,
                color: ColorManager.black,
              ),
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: ColorManager.textLightGrey,
            size: AppSize.s16,
          ),
        ],
      ),
    );
  }
}
