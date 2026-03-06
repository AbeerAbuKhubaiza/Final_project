import 'package:ecommerce_app/core/network/dio_helper.dart';
import '../../home/data/models/product_model.dart';

class CategoryRepo {
  static Future<List<ProductModel>> getProductsByCategory(
    String category,
  ) async {
    try {
      final response = await DioHelper.getData(
        url: '/products/category/$category',
      );
      final List<dynamic> productsJson = response.data['products'];
      return productsJson.map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<List<String>> getCategoriesList() async {
    try {
      final response = await DioHelper.getData(url: '/products/category-list');
      return List<String>.from(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
