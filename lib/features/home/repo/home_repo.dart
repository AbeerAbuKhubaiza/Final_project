import 'package:ecommerce_app/core/network/dio_helper.dart';
import '../data/models/product_model.dart';

class HomeRepo {
  static Future<List<ProductModel>> getProducts() async {
    try {
      final response = await DioHelper.getData(url: '/products?limit=30');

      if (response.statusCode == 200) {
        final List<dynamic> productsJson = response.data['products'];
        return productsJson.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<List<ProductModel>> getPopularProducts() async {
    try {
      final response = await DioHelper.getData(
        url: '/products/category/mobile-accessories',
      );
      if (response.statusCode == 200) {
        final List<dynamic> productsJson = response.data['products'];
        return productsJson.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load popular products");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
