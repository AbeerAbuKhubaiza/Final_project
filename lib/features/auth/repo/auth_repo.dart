import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/dio_helper.dart';
import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepo {
  static Future<dynamic> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: '/auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        final user = UserModel.fromJson(response.data);

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', user.token);
        await prefs.setString('name', user.firstName);
        print(" Token Saved Successfully: ${user.token}"); 

        return user;
      } else {
        return "Login Failed: ${response.statusMessage}";
      }
    } on DioException catch (e) {
      return e.response?.data['message'] ?? "Connection Error";
    } catch (e) {
      return e.toString();
    }
  }

  static Future<dynamic> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: '/users/add',
        data: {
          'firstName': name,
          'email': email,
          'password': password,
          'age': 25,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return "Success";
      } else {
        return "Signup Failed";
      }
    } on DioException catch (e) {
      return e.response?.data['message'] ?? "Connection Error";
    } catch (e) {
      return e.toString();
    }
  }
}
