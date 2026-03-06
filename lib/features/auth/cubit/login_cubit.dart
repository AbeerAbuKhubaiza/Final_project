import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isObscure = true;
  bool isRememberMe = false;

  void toggleVisibility() {
    isObscure = !isObscure;
    emit(LoginObscureChanged());
  }

  void toggleRememberMe(bool? value) {
    isRememberMe = value ?? false;
    emit(LoginRememberMeChanged());
  }

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      emit(LoginLoading());

      final result = await AuthRepo.login(
        username: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (result is UserModel) {
        emit(LoginSuccess());
        print("Token: ${result.token}");
      } else {
        emit(LoginError(result.toString()));
      }
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
