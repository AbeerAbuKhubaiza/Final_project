import 'package:ecommerce_app/core/network/dio_helper.dart';
import 'package:ecommerce_app/features/profile/cubit/profile_cubit.dart';
import 'package:ecommerce_app/features/wishlist/cubit/wishlist_cubit.dart';
import 'package:ecommerce_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/onboarding/cubit/onboarding_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => WishlistCubit()),

        BlocProvider(create: (_) => OnboardingCubit()),
        BlocProvider(create: (_) => ProfileCubit()..getUserData()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
