import 'package:ecommerce_app/core/constants/app_colors.dart';
import 'package:ecommerce_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../categories/cubit/category_cubit.dart';
import '../../../categories/cubit/category_state.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit()..getAllCategories(),
      child: Column(
        children: [
          _buildSectionTitle(context, 'Categories'),
          const SizedBox(height: 15),

          SizedBox(
            height: 100,
            child: BlocBuilder<CategoryCubit, CategoryState>(
              builder: (context, state) {
                if (state is CategoryLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (state is CategoryListSuccess) {
                  return ListView.separated(
                    scrollDirection: Axis.horizontal, 
                    itemCount: state.categories.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final catName = state.categories[index];

                      return _buildCircleCategoryItem(
                        context,
                        title: _capitalize(catName),
                        icon: _getCategoryIcon(catName),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.products,
                            arguments: catName,
                          );
                        },
                      );
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleCategoryItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ), 
            ),
            child: Icon(
              icon,
              color: Colors.grey.shade600, 
              size: 34,
            ),
          ),
          const SizedBox(height: 8),

          SizedBox(
            width: 70,
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, AppRouter.categories),
          child: Container(
            padding: const EdgeInsets.all(5),
            child: Text(
              "See All",
              style: TextStyle(color: AppColors.primary, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }

  String _capitalize(String s) {
    return s
        .replaceAll('-', ' ')
        .split(' ')
        .map(
          (str) => str.isNotEmpty
              ? '${str[0].toUpperCase()}${str.substring(1)}'
              : '',
        )
        .join(' ');
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'beauty':
        return Icons.brush;
      case 'fragrances':
        return Icons.local_florist;
      case 'furniture':
        return Icons.chair;
      case 'groceries':
        return Icons.shopping_cart;
      case 'home-decoration':
        return Icons.weekend;
      case 'kitchen-accessories':
        return Icons.kitchen;
      case 'laptops':
        return Icons.laptop_mac;
      case 'mens-shirts':
        return Icons.checkroom;
      case 'mens-shoes':
        return Icons.do_not_step;
      case 'mens-watches':
        return Icons.watch;
      case 'mobile-accessories':
        return Icons.smartphone;
      case 'motorcycle':
        return Icons.two_wheeler;
      case 'skin-care':
        return Icons.face;
      case 'smartphones':
        return Icons.phone_android;
      case 'sports-accessories':
        return Icons.sports_soccer;
      case 'sunglasses':
        return Icons.remove_red_eye;
      case 'tablets':
        return Icons.tablet_mac;
      case 'tops':
        return Icons.checkroom;
      case 'vehicle':
        return Icons.directions_car;
      case 'womens-bags':
        return Icons.shopping_bag;
      case 'womens-dresses':
        return Icons.accessibility_new;
      case 'womens-jewellery':
        return Icons.diamond;
      case 'womens-shoes':
        return Icons.roller_skating;
      case 'womens-watches':
        return Icons.watch_later;
      default:
        return Icons.grid_view;
    }
  }
}
