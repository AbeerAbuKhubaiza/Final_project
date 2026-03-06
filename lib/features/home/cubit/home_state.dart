import '../data/models/product_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<ProductModel> flashDeals;
  final List<ProductModel> popularProducts;

  HomeSuccess({required this.flashDeals, required this.popularProducts});
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
