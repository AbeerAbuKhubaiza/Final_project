import 'package:ecommerce_app/core/constants/app_colors.dart';
import 'package:ecommerce_app/features/categories/view/categories_screen.dart';
import 'package:ecommerce_app/features/home/view/home_screen.dart';
import 'package:ecommerce_app/features/profile/view/profile_screen.dart';
import 'package:ecommerce_app/features/wishlist/view/wishlist_screen.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CategoriesScreen(isFromLayout: true),
    const WishlistScreen(isFromLayout: true),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 30),
        height: 70, 
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35), 
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 5),
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
          children: [
            _buildNavItem(Icons.home, 0),
            _buildNavItem(Icons.grid_view_rounded, 1),
            _buildNavItem(Icons.favorite, 2), 
            _buildNavItem(Icons.person, 3), 
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.grey.shade400,
          size: 26,
        ),
      ),
    );
  }
}
