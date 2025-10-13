import 'package:bloc/bloc.dart';
import 'package:eshop/domain/models/category.dart';
import 'package:eshop/domain/usecase/base_usecase.dart';
import 'package:eshop/domain/usecase/category_usecase.dart';
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryUsecase _categoryUsecase;

  CategoryCubit(this._categoryUsecase) : super(CategoryInitial());

  // Get categories from API
  Future<void> getCategories() async {
    emit(CategoryLoading());

    try {
      final result = await _categoryUsecase.call(const NoParams());

      result.fold(
        (failure) {
          emit(CategoryError(message: failure.message));
        },
        (categories) {
          emit(CategoryLoaded(categories: categories));
        },
      );
    } catch (e) {
      emit(
        CategoryError(message: 'An unexpected error occurred: ${e.toString()}'),
      );
    }
  }

  // Refresh categories
  Future<void> refreshCategories() async {
    await getCategories();
  }

  // Get category by id
  Category? getCategoryById(int id) {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      try {
        return currentState.categories.firstWhere(
          (category) => category.id == id,
        );
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  // Get categories count
  int getCategoriesCount() {
    final currentState = state;
    if (currentState is CategoryLoaded) {
      return currentState.categories.length;
    }
    return 0;
  }
}
