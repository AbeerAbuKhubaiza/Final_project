import 'package:flutter_bloc/flutter_bloc.dart';
import '../../home/data/models/product_model.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitial());

  List<ProductModel> wishlist = [];

  void toggleWishlist(ProductModel product) {
    final isExist = wishlist.any((element) => element.id == product.id);

    if (isExist) {
      wishlist.removeWhere((element) => element.id == product.id);
    } else {
      wishlist.add(product);
    }
    emit(WishlistUpdated(List.from(wishlist)));
  }

  bool isInWishlist(int id) {
    return wishlist.any((element) => element.id == id);
  }
}
