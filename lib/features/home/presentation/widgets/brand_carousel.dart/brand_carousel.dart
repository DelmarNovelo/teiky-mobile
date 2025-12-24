import 'package:flutter/material.dart';
import 'package:teiky/features/home/data/dtos/brand_carousel_dto.dart';
import 'package:teiky/features/home/presentation/widgets/brand_carousel.dart/brand_carousel_item.dart';
import 'package:teiky/features/home/presentation/widgets/carousel_title.dart';

class BrandCarousel extends StatelessWidget {
  final List<BrandCarouselDto> brandCarouselDtos;
  const BrandCarousel({super.key, required this.brandCarouselDtos});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselTitle(title: 'Negocios sugeridos', onPressed: () {}),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 8,
            children: List.generate(brandCarouselDtos.length, (index) {
              final BrandCarouselDto dto = brandCarouselDtos[index];

              return BrandCarouselItem(name: dto.name, imageUrl: dto.imageUrl);
            }).toList(),
          ),
        ),
      ],
    );
  }
}
