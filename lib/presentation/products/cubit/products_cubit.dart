import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eshop/domain/models/product.dart';
import 'package:eshop/domain/models/flash_sale.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';
import 'package:eshop/domain/usecase/top_products_usecase.dart';
import 'package:eshop/domain/usecase/new_products_usecase.dart';
import 'package:eshop/domain/usecase/flash_sale_products_usecase.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final TopProductsUsecase topProductsUsecase;
  final NewProductsUsecase newProductsUsecase;
  final FlashSaleProductsUsecase flashSaleProductsUsecase;

  ProductsCubit(
    this.topProductsUsecase,
    this.newProductsUsecase,
    this.flashSaleProductsUsecase,
  ) : super(ProductsDataState());

  Future<void> getTopProducts() async {
    final currentState = state;
    if (currentState is ProductsDataState) {
      emit(
        currentState.copyWith(
          isTopProductsLoading: true,
          topProductsError: null,
        ),
      );
    } else {
      emit(ProductsDataState(isTopProductsLoading: true));
    }

    final result = await topProductsUsecase.call(const NoParams());

    final currentStateAfter = state;
    if (currentStateAfter is ProductsDataState) {
      result.fold(
        (failure) => emit(
          currentStateAfter.copyWith(
            isTopProductsLoading: false,
            topProductsError: failure.message,
          ),
        ),
        (products) => emit(
          currentStateAfter.copyWith(
            isTopProductsLoading: false,
            topProducts: products,
            topProductsError: null,
          ),
        ),
      );
    }
  }

  Future<void> refreshTopProducts() async {
    final result = await topProductsUsecase.call(const NoParams());

    final currentState = state;
    if (currentState is ProductsDataState) {
      result.fold(
        (failure) =>
            emit(currentState.copyWith(topProductsError: failure.message)),
        (products) => emit(
          currentState.copyWith(topProducts: products, topProductsError: null),
        ),
      );
    }
  }

  // New Products Methods
  Future<void> getNewProducts() async {
    final currentState = state;
    if (currentState is ProductsDataState) {
      emit(
        currentState.copyWith(
          isNewProductsLoading: true,
          newProductsError: null,
        ),
      );
    } else {
      emit(ProductsDataState(isNewProductsLoading: true));
    }

    final result = await newProductsUsecase.call(const NoParams());

    final currentStateAfter = state;
    if (currentStateAfter is ProductsDataState) {
      result.fold(
        (failure) => emit(
          currentStateAfter.copyWith(
            isNewProductsLoading: false,
            newProductsError: failure.message,
          ),
        ),
        (products) => emit(
          currentStateAfter.copyWith(
            isNewProductsLoading: false,
            newProducts: products,
            newProductsError: null,
          ),
        ),
      );
    }
  }

  Future<void> refreshNewProducts() async {
    final result = await newProductsUsecase.call(const NoParams());

    final currentState = state;
    if (currentState is ProductsDataState) {
      result.fold(
        (failure) =>
            emit(currentState.copyWith(newProductsError: failure.message)),
        (products) => emit(
          currentState.copyWith(newProducts: products, newProductsError: null),
        ),
      );
    }
  }

  // Helper methods
  int getTopProductsCount() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.topProducts != null) {
      return currentState.topProducts!.length;
    }
    return 0;
  }

  Product? getTopProductById(String id) {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.topProducts != null) {
      try {
        return currentState.topProducts!.firstWhere(
          (product) => product.id == id,
        );
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  List<Product> getCurrentTopProducts() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.topProducts != null) {
      return currentState.topProducts!;
    }
    return [];
  }

  int getNewProductsCount() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.newProducts != null) {
      return currentState.newProducts!.length;
    }
    return 0;
  }

  Product? getNewProductById(String id) {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.newProducts != null) {
      try {
        return currentState.newProducts!.firstWhere(
          (product) => product.id == id,
        );
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  List<Product> getCurrentNewProducts() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.newProducts != null) {
      return currentState.newProducts!;
    }
    return [];
  }

  // Flash Sale Methods
  Future<void> getFlashSaleProducts() async {
    final currentState = state;
    if (currentState is ProductsDataState) {
      emit(
        currentState.copyWith(isFlashSaleLoading: true, flashSaleError: null),
      );
    } else {
      emit(ProductsDataState(isFlashSaleLoading: true));
    }

    final result = await flashSaleProductsUsecase.call(const NoParams());

    final currentStateAfter = state;
    if (currentStateAfter is ProductsDataState) {
      result.fold(
        (failure) => emit(
          currentStateAfter.copyWith(
            isFlashSaleLoading: false,
            flashSaleError: failure.message,
          ),
        ),
        (flashSale) => emit(
          currentStateAfter.copyWith(
            isFlashSaleLoading: false,
            flashSale: flashSale,
            flashSaleError: null,
          ),
        ),
      );
    }
  }

  Future<void> refreshFlashSaleProducts() async {
    final result = await flashSaleProductsUsecase.call(const NoParams());

    final currentState = state;
    if (currentState is ProductsDataState) {
      result.fold(
        (failure) =>
            emit(currentState.copyWith(flashSaleError: failure.message)),
        (flashSale) => emit(
          currentState.copyWith(flashSale: flashSale, flashSaleError: null),
        ),
      );
    }
  }

  FlashSale? getCurrentFlashSale() {
    final currentState = state;
    if (currentState is ProductsDataState) {
      return currentState.flashSale;
    }
    return null;
  }

  List<Product> getCurrentFlashSaleProducts() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.flashSale != null) {
      return currentState.flashSale!.products;
    }
    return [];
  }

  DateTime? getFlashSaleEndTime() {
    final currentState = state;
    if (currentState is ProductsDataState && currentState.flashSale != null) {
      return currentState.flashSale!.endTime;
    }
    return null;
  }
}
