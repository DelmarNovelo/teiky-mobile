import 'package:flutter/material.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';

class CarouselTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  const CarouselTitle({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyles.h3WithColor(isDark ? Colors.white : Colors.black),
        ),
        IconButton(
          onPressed: () => onPressed,
          icon: const Icon(Icons.keyboard_arrow_right),
        ),
      ],
    );
  }
}
