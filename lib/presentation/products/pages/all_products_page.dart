import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/presentation/common/widgets/product_card.dart';
import 'package:eshop/presentation/products/cubit/products_cubit.dart';
import 'package:eshop/presentation/product_details/view/product_details_page.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum ProductType { topProducts, newProducts, flashSale, allProducts }

class AllProductsPage extends StatefulWidget {
  final ProductType productType;
  final String? customTitle;

  const AllProductsPage({
    super.key,
    required this.productType,
    this.customTitle,
  });

  @override
  State<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends State<AllProductsPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadProducts() {
    switch (widget.productType) {
      case ProductType.topProducts:
        context.read<ProductsCubit>().getTopProducts();
        break;
      case ProductType.newProducts:
        context.read<ProductsCubit>().getNewProducts();
        break;
      case ProductType.flashSale:
        context.read<ProductsCubit>().getFlashSaleProducts();
        break;
      case ProductType.allProducts:
        // Load all products (you can implement this in ProductsCubit)
        context.read<ProductsCubit>().getTopProducts();
        context.read<ProductsCubit>().getNewProducts();
        break;
    }
  }

  String get _pageTitle {
    if (widget.customTitle != null) return widget.customTitle!;

    switch (widget.productType) {
      case ProductType.topProducts:
        return 'Top Products';
      case ProductType.newProducts:
        return 'New Items';
      case ProductType.flashSale:
        return 'Flash Sale';
      case ProductType.allProducts:
        return 'All Products';
    }
  }

  List<Product> _getProductsFromState(ProductsState state) {
    if (state is! ProductsDataState) return [];

    switch (widget.productType) {
      case ProductType.topProducts:
        return state.topProducts ?? [];
      case ProductType.newProducts:
        return state.newProducts ?? [];
      case ProductType.flashSale:
        return state.flashSale?.products ?? [];
      case ProductType.allProducts:
        final allProducts = <Product>[];
        if (state.topProducts != null) allProducts.addAll(state.topProducts!);
        if (state.newProducts != null) allProducts.addAll(state.newProducts!);
        if (state.flashSale?.products != null)
          allProducts.addAll(state.flashSale!.products);
        // Remove duplicates based on product ID
        final uniqueProducts = <String, Product>{};
        for (var product in allProducts) {
          uniqueProducts[product.id] = product;
        }
        return uniqueProducts.values.toList();
    }
  }

  bool _isLoadingFromState(ProductsState state) {
    if (state is! ProductsDataState) return false;

    switch (widget.productType) {
      case ProductType.topProducts:
        return state.isTopProductsLoading;
      case ProductType.newProducts:
        return state.isNewProductsLoading;
      case ProductType.flashSale:
        return state.isFlashSaleLoading;
      case ProductType.allProducts:
        return state.isTopProductsLoading || state.isNewProductsLoading;
    }
  }

  String? _getErrorFromState(ProductsState state) {
    if (state is! ProductsDataState) return null;

    switch (widget.productType) {
      case ProductType.topProducts:
        return state.topProductsError;
      case ProductType.newProducts:
        return state.newProductsError;
      case ProductType.flashSale:
        return state.flashSaleError;
      case ProductType.allProducts:
        return state.topProductsError ?? state.newProductsError;
    }
  }

  List<Product> _filterProducts(List<Product> products) {
    if (_searchQuery.isEmpty) return products;

    return products.where((product) {
      return product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: ColorManager.black,
            size: AppSize.s20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          _pageTitle,
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            Expanded(
              child: BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  final isLoading = _isLoadingFromState(state);
                  final error = _getErrorFromState(state);
                  final products = _getProductsFromState(state);
                  final filteredProducts = _filterProducts(products);

                  if (isLoading && products.isEmpty) {
                    return _buildLoadingState();
                  }

                  if (error != null && products.isEmpty) {
                    return _buildErrorState(error);
                  }

                  if (filteredProducts.isEmpty && _searchQuery.isNotEmpty) {
                    return _buildEmptySearchState();
                  }

                  if (products.isEmpty) {
                    return _buildEmptyState();
                  }

                  return _buildProductsGrid(filteredProducts);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.s12),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'search_products'.tr(),
          hintStyle: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.grey,
          ),
          prefixIcon: Icon(Icons.search, color: ColorManager.grey),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: ColorManager.grey),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p16,
            vertical: AppPadding.p12,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: ColorManager.primary),
          const SizedBox(height: AppSize.s16),
          Text(
            'Loading products...',
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: ColorManager.error,
              size: AppSize.s64,
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'Something went wrong',
              style: getBoldStyle(
                fontSize: FontSize.s18,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              error,
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s20),
            ElevatedButton(
              onPressed: _loadProducts,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSize.s8),
                ),
              ),
              child: Text(
                'Retry',
                style: getBoldStyle(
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
        padding: const EdgeInsets.all(AppPadding.p20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              color: ColorManager.grey,
              size: AppSize.s64,
            ),
            const SizedBox(height: AppSize.s16),
            Text(
              'no_products_found'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              'There are no products available in this category right now.',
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

  Widget _buildEmptySearchState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, color: ColorManager.grey, size: AppSize.s64),
            const SizedBox(height: AppSize.s16),
            Text(
              'No results found',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s8),
            Text(
              'Try searching for something else or check your spelling.',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s16),
            TextButton(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                });
              },
              child: Text(
                'Clear Search',
                style: getBoldStyle(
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

  Widget _buildProductsGrid(List<Product> products) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: AppSize.s12,
          mainAxisSpacing: AppSize.s16,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return _buildProductCard(product);
        },
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    final bool isFlashSaleProduct = widget.productType == ProductType.flashSale;

    return ProductCard(
      imageUrl: product.images.isNotEmpty
          ? product.images.first
          : 'https://via.placeholder.com/200',
      title: product.name,
      price: '\$${product.price.toStringAsFixed(2)}',
      originalPrice: isFlashSaleProduct && product.originalPrice != null
          ? '\$${product.originalPrice!.toStringAsFixed(2)}'
          : null,
      discount: isFlashSaleProduct && product.originalPrice != null
          ? '${(((product.originalPrice! - product.price) / product.originalPrice!) * 100).round()}% OFF'
          : null,
      product: product,
      showWishlistIcon: true,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsWrapper(product: product),
          ),
        );
      },
    );
  }
}
