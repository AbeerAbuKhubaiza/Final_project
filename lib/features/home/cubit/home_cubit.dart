import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  Future<void> getHomeData() async {
    emit(HomeLoading());
    try {
      final flashDeals = await HomeRepo.getProducts();
      final popular = await HomeRepo.getPopularProducts();

      emit(HomeSuccess(flashDeals: flashDeals, popularProducts: popular));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
