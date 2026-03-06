import 'package:ecommerce_app/features/home/cubit/home_cubit.dart';
import 'package:ecommerce_app/features/home/cubit/home_state.dart';
import 'package:ecommerce_app/features/home/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import 'widgets/categories_section.dart';
import 'widgets/custom_search_bar.dart';
import 'widgets/home_header.dart';
import 'widgets/product_card.dart';
import 'widgets/promo_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: Scaffold(
        backgroundColor: const Color(0xFFFDFDFD),

        body: SafeArea(
          bottom: false, 
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }
                if (state is HomeError) {
                  return Center(child: Text(state.message));
                }
                if (state is HomeSuccess) {
                  List<ProductModel> bannerProducts = [];
                  if (state.flashDeals.length >= 15) {
                    bannerProducts.add(state.flashDeals[0]);
                    bannerProducts.add(state.flashDeals[6]);
                    bannerProducts.add(state.flashDeals[12]);
                  } else {
                    bannerProducts = state.flashDeals.take(3).toList();
                  }

                  return ListView(
                    padding: const EdgeInsets.only(
                      bottom: 100,
                    ), 
                    children: [
                      const SizedBox(height: 20),
                      const HomeHeader(),
                      const SizedBox(height: 20),
                      const CustomSearchBar(),
                      const SizedBox(height: 20),
                      PromoBanner(products: bannerProducts),
                      const SizedBox(height: 20),
                      const CategoriesSection(),
                      const SizedBox(height: 20),
                      _buildSectionHeader('Flash Deals For You'),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 220,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.flashDeals.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 15),
                          itemBuilder: (context, index) {
                            return ProductCard(
                              product: state.flashDeals[index],
                              isFlashDeal: true,
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Popular Product',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 250,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.popularProducts.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 15),
                          itemBuilder: (context, index) {
                            return ProductCard(
                              product: state.popularProducts[index],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Text('See All', style: TextStyle(color: AppColors.primary)),
      ],
    );
  }
}
