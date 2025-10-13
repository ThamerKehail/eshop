import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/presentation/category/cubit/category_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:eshop/domain/models/category.dart';

class AllCategoriesPage extends StatefulWidget {
  const AllCategoriesPage({super.key});

  @override
  State<AllCategoriesPage> createState() => _AllCategoriesPageState();
}

class _AllCategoriesPageState extends State<AllCategoriesPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Category> _filteredCategories = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });

    // Load categories if not already loaded
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<CategoryCubit>().state;
      if (state is! CategoryLoaded) {
        context.read<CategoryCubit>().getCategories();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Category> _filterCategories(List<Category> categories) {
    if (_searchQuery.isEmpty) {
      return categories;
    }
    return categories.where((category) {
      return category.name.toLowerCase().contains(_searchQuery) ||
          category.description.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        title: Text(
          'all_categories'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.black,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorManager.black,
            size: AppSize.s20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: ColorManager.primary,
              size: AppSize.s24,
            ),
            onPressed: () {
              context.read<CategoryCubit>().refreshCategories();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          _buildSearchBar(),

          // Categories List
          Expanded(
            child: BlocBuilder<CategoryCubit, CategoryState>(
              builder: (context, state) {
                if (state is CategoryLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CategoryError) {
                  return _buildErrorState(state.message);
                } else if (state is CategoryLoaded) {
                  _filteredCategories = _filterCategories(state.categories);

                  if (_filteredCategories.isEmpty && _searchQuery.isNotEmpty) {
                    return _buildNoSearchResults();
                  } else if (_filteredCategories.isEmpty) {
                    return _buildEmptyState();
                  }

                  return _buildCategoriesGrid(_filteredCategories);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'search_categories'.tr(),
          hintStyle: getRegularStyle(
            fontSize: FontSize.s16,
            color: ColorManager.grey,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: ColorManager.grey,
            size: AppSize.s20,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: ColorManager.grey,
                    size: AppSize.s20,
                  ),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
            borderSide: BorderSide(
              color: ColorManager.grey.withOpacity(0.3),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
            borderSide: BorderSide(color: ColorManager.primary, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
            borderSide: BorderSide(
              color: ColorManager.grey.withOpacity(0.3),
              width: 1,
            ),
          ),
          filled: true,
          fillColor: ColorManager.grey.withOpacity(0.05),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p16,
            vertical: AppPadding.p12,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesGrid(List<Category> categories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results Count
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
          child: Text(
            _searchQuery.isNotEmpty
                ? '${categories.length} ${'results_found'.tr()}'
                : '${categories.length} ${categories.length == 1 ? 'category'.tr() : 'categories'.tr()}',
            style: getMediumStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
        ),
        const SizedBox(height: AppSize.s16),

        // Grid View
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSize.s16,
                mainAxisSpacing: AppSize.s16,
                childAspectRatio: 0.70,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return _buildCategoryCard(category, index);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(Category category, int index) {
    // Colors for category cards
    final colors = [
      Colors.orange.shade100,
      Colors.blue.shade100,
      Colors.green.shade100,
      Colors.purple.shade100,
      Colors.red.shade100,
      Colors.teal.shade100,
      Colors.indigo.shade100,
      Colors.pink.shade100,
    ];

    final iconColors = [
      Colors.orange,
      Colors.blue,
      Colors.green,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
    ];

    final icons = [
      Icons.phone_android,
      Icons.checkroom,
      Icons.home,
      Icons.fitness_center,
      Icons.menu_book,
      Icons.toys,
      Icons.computer,
      Icons.local_grocery_store,
    ];

    return GestureDetector(
      onTap: () {
        _navigateToCategoryProducts(category);
      },
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(AppSize.s16),
          border: Border.all(
            color: ColorManager.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: ColorManager.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Image/Icon Section
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors[index % colors.length],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppSize.s16),
                    topRight: Radius.circular(AppSize.s16),
                  ),
                ),
                child: category.images.isNotEmpty
                    ? ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(AppSize.s16),
                          topRight: Radius.circular(AppSize.s16),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              child: GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 2,
                                crossAxisSpacing: 2,
                                mainAxisSpacing: 2,
                                children: List.generate(
                                  category.images.length >= 4
                                      ? 4
                                      : category.images.length,
                                  (imgIndex) => Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          category.images[imgIndex],
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Overlay gradient
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    ColorManager.black.withOpacity(0.1),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Center(
                        child: Icon(
                          icons[index % icons.length],
                          size: AppSize.s48,
                          color: iconColors[index % iconColors.length],
                        ),
                      ),
              ),
            ),

            // Category Info Section
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: getBoldStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSize.s4),
                    Text(
                      category.description,
                      style: getRegularStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.grey,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    // Browse arrow
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'browse'.tr(),
                          style: getMediumStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.primary,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: AppSize.s12,
                          color: ColorManager.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 80, color: ColorManager.error),
            const SizedBox(height: AppSize.s16),
            Text(
              'failed_to_load_categories'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s18,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              message,
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s20),
            ElevatedButton.icon(
              onPressed: () {
                context.read<CategoryCubit>().getCategories();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppPadding.p24,
                  vertical: AppPadding.p12,
                ),
              ),
              icon: Icon(Icons.refresh, color: ColorManager.white),
              label: Text(
                'retry'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category_outlined,
              size: 80,
              color: ColorManager.grey.withOpacity(0.5),
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'no_categories_available'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s18,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              'check_back_later_for_new_categories'.tr(),
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoSearchResults() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: ColorManager.grey.withOpacity(0.5),
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'no_results_found'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s18,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              'try_searching_with_different_keywords'.tr(),
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s20),
            TextButton(
              onPressed: () {
                _searchController.clear();
              },
              child: Text(
                'clear_search'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToCategoryProducts(Category category) {
    // Navigate to category products page
    // You can implement this based on your routing setup
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${'navigating_to'.tr()} ${category.name} ${'products'.tr()}',
        ),
        backgroundColor: ColorManager.primary,
        duration: const Duration(seconds: 2),
      ),
    );

    // Example navigation (implement based on your routes):
    // Navigator.pushNamed(context, '/category-products', arguments: category);
  }
}
