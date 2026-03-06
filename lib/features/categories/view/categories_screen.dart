import 'package:ecommerce_app/features/categories/view/widgets/category_banner_card.dart';
import 'package:ecommerce_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../home/view/widgets/custom_search_bar.dart';
import '../cubit/category_cubit.dart';
import '../cubit/category_state.dart';
import 'widgets/category_grid_item.dart';

class CategoriesScreen extends StatelessWidget {
  final bool isFromLayout;

  const CategoriesScreen({super.key, this.isFromLayout = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit()..getCategoryPageData(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text(
            "Categories",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          automaticallyImplyLeading: !isFromLayout,
          leading: isFromLayout ? null : const BackButton(color: Colors.white),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CustomSearchBar(),
              const SizedBox(height: 20),

              Expanded(
                child: BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state is CategoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    if (state is CategoryPageDataSuccess) {
                      return CustomScrollView(
                        slivers: [
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 15),
                              child: Text(
                                "Featured Categories",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          SliverToBoxAdapter(
                            child: Column(
                              children: [
                                CategoryBannerCard(
                                  title: "Latest Smartphones",
                                  subtitle:
                                      "Discover the newest mobile technology",
                                  imageUrl: state.featuredPhone?.thumbnail,
                                  color: const Color(
                                    0xFF67C4A7,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                CategoryBannerCard(
                                  title: "Gaming Laptops",
                                  subtitle: "High-performance computing power",
                                  imageUrl: state.featuredLaptop?.thumbnail,
                                  color: const Color(
                                    0xFF399D98,
                                  ), 
                                ),
                                const SizedBox(height: 25), 
                              ],
                            ),
                          ),

                          SliverGrid(
                            gridDelegate:
                                 SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 15,
                                  childAspectRatio: 0.95,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final catName = state.categories[index];
                                final count = state.categoryCounts[catName] ?? 0;

                              return CategoryGridItem(
                                title: _capitalize(catName),
                                subtitle: "+$count Product", 
                                icon: _getCategoryIcon(catName),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRouter.products,
                                  arguments: catName,
                                ),
                              );
                            }, childCount: state.categories.length),
                          ),

                          const SliverPadding(
                            padding: EdgeInsets.only(bottom: 100),
                          ),
                        ],
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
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
