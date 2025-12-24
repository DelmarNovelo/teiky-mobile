import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/features/home/data/dtos/brand_carousel_dto.dart';
import 'package:teiky/features/home/data/dtos/business_carousel_dto.dart';
import 'package:teiky/features/home/data/dtos/category_product_dto.dart';
import 'package:teiky/features/home/presentation/widgets/brand_carousel.dart/brand_carousel.dart';
import 'package:teiky/features/home/presentation/widgets/business_carousel.dart/business_carousel.dart';
import 'package:teiky/features/home/presentation/widgets/category_carousel/category_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          elevation: 2,
          pinned: true,
          title: GestureDetector(
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Zona 0, La Libertad, Peten, Ruta Sayaxche LIma',
                    style: TextStyles.bodyLargeWithColor(Colors.black),
                  ),
                ),
                Expanded(flex: 1, child: Container()),
              ],
            ),
          ),
          automaticallyImplyLeading: false,
          actions: [
            badges.Badge(
              position: badges.BadgePosition.topEnd(top: 0, end: 2),
              badgeContent: const Text(
                '3',
                style: TextStyle(color: Colors.white),
              ),
              badgeStyle: badges.BadgeStyle(
                badgeColor: Theme.of(context).primaryColor,
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined),
              ),
            ),

            badges.Badge(
              position: badges.BadgePosition.topEnd(top: 0, end: 2),
              badgeContent: const Text(
                '3',
                style: TextStyle(color: Colors.white),
              ),
              badgeStyle: badges.BadgeStyle(
                badgeColor: Theme.of(context).primaryColor,
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BrandCarousel(brandCarouselDtos: brandCarouselDtos),
                const SizedBox(height: 24),
                CategoryCarousel(categoryProductsDto: categoryProductsDto2),
                const SizedBox(height: 24),
                CategoryCarousel(categoryProductsDto: categoryProductsDto),
                const SizedBox(height: 16),
                BusinessCarousel(businessesCarouselDto: businessesCarouselDto),
                const SizedBox(height: 16),
                BusinessCarousel(businessesCarouselDto: businessesCarouselDto2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
