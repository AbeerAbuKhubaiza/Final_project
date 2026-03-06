import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:ecommerce_app/features/profile/view/widgets/logout_dialog.dart';
import 'package:ecommerce_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import 'widgets/profile_menu_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Profile", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.nightlight_round, color: Colors.white),
          ),
        ],
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is LogoutSuccess) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRouter.login,
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading)
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
    
          String name = "Guest";
          String email = "";
          String image = "";
          UserModel? userModel;
    
          if (state is ProfileLoaded) {
            name =
                "${state.user.firstName} ${state.user.lastName}"; 
            email = state.user.email;
            image = state.user.image;
            userModel = state.user;

          }
    
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 110,
                      width: 110,
                      child: CircularProgressIndicator(
                        value: 0.70, 
                        strokeWidth: 3,
                        color: AppColors.primary,
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: image.isNotEmpty
                          ? NetworkImage(image)
                          : null,
    
                      child: image.isEmpty
                          ? const Icon(Icons.person, size: 50)
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),
                const SizedBox(height: 5), 
                Text(
                  email,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
    
                const SizedBox(height: 30),
                    ProfileMenuTile(
                  title: "Edit Profile",
                  icon: Icons.person,
                  onTap: () {
                    if (userModel != null) {
                      Navigator.pushNamed(
                        context,
                        AppRouter.editProfile,
                        arguments:
                            userModel,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please wait for data to load"),
                        ),
                      );
                    }
                  }
                ),
                const Divider(height: 1),
                ProfileMenuTile(
                  title: "Wishlist",
                  icon: Icons.favorite,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.wishlist),
                ),
                const Divider(height: 1),
                ProfileMenuTile(
                  title: "My Order",
                  icon: Icons.receipt_long,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.myOrder),
                ),
                const Divider(height: 1),
                ProfileMenuTile(
                  title: "Notification",
                  icon: Icons.notifications,
                  onTap: () {}, 
                ),
                const Divider(height: 1),
                ProfileMenuTile(
                  title: "Payment Methods",
                  icon: Icons.credit_card,
                  onTap: () {},
                ),
                const Divider(height: 1),
                ProfileMenuTile(
                  title: "Setting",
                  icon: Icons.settings,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRouter.setting),
                ),
                const Divider(height: 1),
                const SizedBox(height: 20),
    
                ProfileMenuTile(
                  title: "Log Out",
                  icon: Icons.logout,
                  iconColor: AppColors.primary,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) =>
                          LogoutDialog(cubit: context.read<ProfileCubit>()),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
