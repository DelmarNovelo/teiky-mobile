import 'package:flutter/material.dart';

class BrandCarouselItem extends StatelessWidget {
  final String name;
  final String imageUrl;
  const BrandCarouselItem({
    super.key,
    required this.name,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 80,
          height: 100,
          child: Column(
            children: [
              Container(
                height: 80,
                width: 80,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.asset(imageUrl, fit: BoxFit.contain),
              ),
              Text(
                name,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
