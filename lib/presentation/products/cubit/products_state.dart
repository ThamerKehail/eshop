part of 'products_cubit.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<Product> products;

  ProductsLoaded({required this.products});
}

class ProductsError extends ProductsState {
  final String message;

  ProductsError({required this.message});
}

// Combined Products State
class ProductsDataState extends ProductsState {
  final List<Product>? topProducts;
  final List<Product>? newProducts;
  final FlashSale? flashSale;
  final bool isTopProductsLoading;
  final bool isNewProductsLoading;
  final bool isFlashSaleLoading;
  final String? topProductsError;
  final String? newProductsError;
  final String? flashSaleError;

  ProductsDataState({
    this.topProducts,
    this.newProducts,
    this.flashSale,
    this.isTopProductsLoading = false,
    this.isNewProductsLoading = false,
    this.isFlashSaleLoading = false,
    this.topProductsError,
    this.newProductsError,
    this.flashSaleError,
  });

  ProductsDataState copyWith({
    List<Product>? topProducts,
    List<Product>? newProducts,
    FlashSale? flashSale,
    bool? isTopProductsLoading,
    bool? isNewProductsLoading,
    bool? isFlashSaleLoading,
    String? topProductsError,
    String? newProductsError,
    String? flashSaleError,
  }) {
    return ProductsDataState(
      topProducts: topProducts ?? this.topProducts,
      newProducts: newProducts ?? this.newProducts,
      flashSale: flashSale ?? this.flashSale,
      isTopProductsLoading: isTopProductsLoading ?? this.isTopProductsLoading,
      isNewProductsLoading: isNewProductsLoading ?? this.isNewProductsLoading,
      isFlashSaleLoading: isFlashSaleLoading ?? this.isFlashSaleLoading,
      topProductsError: topProductsError ?? this.topProductsError,
      newProductsError: newProductsError ?? this.newProductsError,
      flashSaleError: flashSaleError ?? this.flashSaleError,
    );
  }
}
