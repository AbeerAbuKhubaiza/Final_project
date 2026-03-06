import 'package:ecommerce_app/features/home/data/models/product_model.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoryError extends CategoryState {
  final String message;
  CategoryError(this.message);
}

class CategoryProductsSuccess extends CategoryState {
  final List<ProductModel> products;
  final List<String> allCategories;
  final String activeCategory;

  CategoryProductsSuccess({
    required this.products,
    required this.allCategories,
    required this.activeCategory,
  });
}

class CategoryPageDataSuccess extends CategoryState {
  final List<String> categories;
  final ProductModel? featuredPhone;
  final ProductModel? featuredLaptop;

  final Map<String, int> categoryCounts;

  CategoryPageDataSuccess({
    required this.categories,
    this.featuredPhone,
    this.featuredLaptop,
    required this.categoryCounts, 
  });
}

class CategoryListSuccess extends CategoryState {
  final List<String> categories;
  final Map<String, int> categoryCounts;

  CategoryListSuccess({required this.categories, required this.categoryCounts});
}
