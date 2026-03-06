import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:ecommerce_app/features/profile/repo/profile_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  UserModel? currentUser; 


  void getUserData() async {
    emit(ProfileLoading());
    try {
      print(" ProfileCubit: Getting User Data...");

      final user = await ProfileRepo.getUserData();

      print("ProfileCubit: Success! User: ${user.firstName}");

      currentUser = user;
      emit(ProfileLoaded(user));
    } catch (e) {
      print(" ProfileCubit Error: $e");

      emit(ProfileError(e.toString()));
    }
  }

  void updateProfile({required String name, required String phone}) async {
    if (currentUser == null) return;
    emit(ProfileLoading());
    try {
      final updatedUser = await ProfileRepo.updateUserData(
        id: currentUser!.id,
        firstName: name,
        phone: phone,
      );
      currentUser = updatedUser;
      emit(ProfileLoaded(updatedUser));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    emit(LogoutSuccess());
  }
}
