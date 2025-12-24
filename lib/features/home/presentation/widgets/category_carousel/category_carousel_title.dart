import 'package:flutter/material.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';

class CategoryCarouselTitle extends StatelessWidget {
  final String title;
  final String businessName;
  final VoidCallback? onPressed;
  const CategoryCarouselTitle({
    super.key,
    required this.title,
    required this.businessName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyles.h3WithColor(
                      isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    businessName,
                    style: TextStyles.bodyLargeWithColor(
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => onPressed,
              icon: const Icon(Icons.keyboard_arrow_right, size: 32),
            ),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
