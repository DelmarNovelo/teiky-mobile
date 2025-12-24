import 'package:flutter/material.dart';
import 'package:teiky/features/home/data/dtos/category_product_dto.dart';
import 'package:teiky/features/home/presentation/widgets/category_carousel/category_carousel_item.dart';
import 'package:teiky/features/home/presentation/widgets/category_carousel/category_carousel_title.dart';

class CategoryCarousel extends StatefulWidget {
  final CategoryProductsDto categoryProductsDto;
  const CategoryCarousel({super.key, required this.categoryProductsDto});

  @override
  State<CategoryCarousel> createState() => _CategoryCarouselState();
}

class _CategoryCarouselState extends State<CategoryCarousel> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryCarouselTitle(
          title: widget.categoryProductsDto.title,
          businessName: widget.categoryProductsDto.businessName,
          onPressed: () {},
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 16,
            children: List.generate(
              widget.categoryProductsDto.categoryProductDtos.length,
              (index) {
                final CategoryProductDto dto =
                    widget.categoryProductsDto.categoryProductDtos[index];

                return CategoryCarouselItem(categoryProductDto: dto);
              },
            ).toList(),
          ),
        ),
      ],
    );
  }
}
