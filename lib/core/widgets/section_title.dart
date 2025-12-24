import 'package:flutter/material.dart';
import 'package:teiky/core/utils/text_styles.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.withWeight(
            TextStyles.bodyLargeWithColor(Colors.black),
            FontWeight.w700,
          ),
        ),
        subtitle != null ? const SizedBox(height: 4) : const SizedBox(),
        subtitle != null
            ? Text('Identifica esta dirección con facilidad la próxima vez')
            : const SizedBox(),
      ],
    );
  }
}
