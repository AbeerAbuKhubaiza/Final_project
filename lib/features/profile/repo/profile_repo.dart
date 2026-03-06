import 'package:ecommerce_app/core/network/dio_helper.dart';
import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepo {
  static Future<UserModel> getUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      print(" Token from Prefs: $token");

      if (token == null) {
        throw Exception("No Token Found! Please Login.");
      }

      final response = await DioHelper.getData(url: '/auth/me', token: token);

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<UserModel> updateUserData({
    required int id,
    required String firstName,
    required String phone,
  }) async {
    try {
      final response = await DioHelper.putData(
        url: '/users/$id', 
        data: {'firstName': firstName, 'phone': phone},
      );
      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
