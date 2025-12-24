import 'package:flutter/material.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/features/home/data/dtos/category_product_dto.dart';

class CategoryCarouselItem extends StatelessWidget {
  final CategoryProductDto categoryProductDto;
  const CategoryCarouselItem({super.key, required this.categoryProductDto});

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return SizedBox(
      width: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
            width: 250,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: Image.asset(
                categoryProductDto.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          // ListTile(
          //   contentPadding: EdgeInsets.zero,
          //   title: Text('Q ${categoryProductDto.price.toStringAsFixed(2)}'),
          //   subtitle: Text(categoryProductDto.name),
          // ),
          const SizedBox(height: 8),
          Text(
            '\$${categoryProductDto.price.toStringAsFixed(2)}',
            style: TextStyles.itemTitle(isDark),
          ),
          Text(
            categoryProductDto.name,
            style: TextStyles.itemSubtitle(isDark),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
