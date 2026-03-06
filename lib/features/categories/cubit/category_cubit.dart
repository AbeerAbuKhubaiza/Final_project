import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/category_repo.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());

  Future<void> getAllCategories() async {
    emit(CategoryLoading());
    try {
      final categories = await CategoryRepo.getCategoriesList();
      emit(CategoryListSuccess(categories: categories, categoryCounts: {}));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> getCategoryPageData() async {
    emit(CategoryLoading());
    try {
      final categories = await CategoryRepo.getCategoriesList();

      final phones = await CategoryRepo.getProductsByCategory('smartphones');
      final featuredPhone = phones.isNotEmpty ? phones.first : null;

      final laptops = await CategoryRepo.getProductsByCategory('laptops');
      final featuredLaptop = laptops.isNotEmpty ? laptops.last : null;

      Map<String, int> counts = {};
      final futures = categories.map(
        (cat) => CategoryRepo.getProductsByCategory(cat),
      );
      final results = await Future.wait(futures);

      for (int i = 0; i < categories.length; i++) {
        counts[categories[i]] = results[i].length;
      }

      emit(
        CategoryPageDataSuccess(
          categories: categories,
          featuredPhone: featuredPhone,
          featuredLaptop: featuredLaptop,
          categoryCounts: counts,
        ),
      );
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> getProductsWithTabs(String initialCategory) async {
    emit(CategoryLoading());
    try {
      final categories = await CategoryRepo.getCategoriesList();
      final products = await CategoryRepo.getProductsByCategory(
        initialCategory,
      );

      emit(
        CategoryProductsSuccess(
          products: products,
          allCategories: categories,
          activeCategory: initialCategory,
        ),
      );
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> changeCategoryTab(
    String newCategory,
    List<String> allCats,
  ) async {
    emit(CategoryLoading());
    try {
      final products = await CategoryRepo.getProductsByCategory(newCategory);
      emit(
        CategoryProductsSuccess(
          products: products,
          allCategories: allCats,
          activeCategory: newCategory,
        ),
      );
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
