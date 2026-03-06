import 'package:ecommerce_app/features/auth/view/SuccessScreen.dart';
import 'package:ecommerce_app/features/auth/view/forgot_password_screen.dart';
import 'package:ecommerce_app/features/auth/view/login_screen.dart';
import 'package:ecommerce_app/features/auth/view/reset_password_screen.dart';
import 'package:ecommerce_app/features/auth/view/signup_screen.dart';
import 'package:ecommerce_app/features/auth/view/verify_account_screen.dart';
import 'package:ecommerce_app/features/categories/view/categories_screen.dart';
import 'package:ecommerce_app/features/categories/view/products_screen.dart';
import 'package:ecommerce_app/features/home/view/home_screen.dart';
import 'package:ecommerce_app/features/home/view/main_layout.dart';
import 'package:ecommerce_app/features/onboarding/view/splash_screen.dart';
import 'package:ecommerce_app/features/profile/view/edit_profile_screen.dart';
import 'package:ecommerce_app/features/profile/view/my_order_screen.dart';
import 'package:ecommerce_app/features/profile/view/settings_screen.dart';
import 'package:ecommerce_app/features/profile/view/static_info_screen.dart';
import 'package:ecommerce_app/features/wishlist/view/wishlist_screen.dart';
import 'package:flutter/material.dart';
import '../../features/onboarding/view/onboarding_screen.dart';

class AppRouter {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const forgotPassword = '/forgot-password';
  static const verify = '/verify';
  static const resetPassword = '/reset-password';
  static const successverify = '/success-verify';
  static const mainLayout = '/mainLayout';
  static const home = '/home';
  static const categories = '/categories';
  static const products = '/products';
  static const wishlist = '/wishlist';
  static const profile = '/profile';

  static const editProfile = '/edit-profile';
  static const myOrder = '/my-order';
  static const setting = '/settings';
  static const changePassword = '/change-password';
  static const staticPage = '/static-page';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case signup:
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case verify:
        return MaterialPageRoute(builder: (_) => const VerifyAccountScreen());

      case resetPassword:
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());

      case successverify:
        return MaterialPageRoute(builder: (_) => const SuccessScreen());

      case mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayout());

      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case categories:
        return MaterialPageRoute(builder: (_) => const CategoriesScreen());

      case products:
        final categoryName = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProductsScreen(categoryName: categoryName),
        );

      case wishlist:
        return MaterialPageRoute(builder: (_) => const WishlistScreen());

      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());

      case myOrder:
        return MaterialPageRoute(builder: (_) => const MyOrderScreen());

      case setting:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      // case changePassword:
      //   return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());

      case staticPage:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) =>
              StaticInfoScreen(title: args['title'], content: args['content']),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not Found..'))),
        );
    }
  }
}
