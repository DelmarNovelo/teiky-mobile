import 'package:flutter/material.dart';
import 'package:teiky/features/home/data/dtos/business_carousel_dto.dart';
import 'package:teiky/features/home/presentation/widgets/business_carousel.dart/business_carousel_item.dart';
import 'package:teiky/features/home/presentation/widgets/carousel_title.dart';

class BusinessCarousel extends StatelessWidget {
  final BusinessesCarouselDto businessesCarouselDto;
  const BusinessCarousel({super.key, required this.businessesCarouselDto});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CarouselTitle(title: businessesCarouselDto.title, onPressed: () {}),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 16,
            children: List.generate(
              businessesCarouselDto.businessCarouselDtos.length,
              (index) {
                final BusinessCarouselDto dto =
                    businessesCarouselDto.businessCarouselDtos[index];

                return BusinessCarouselItem(businessCarouselDto: dto);
              },
            ),
          ),
        ),
      ],
    );
  }
}
