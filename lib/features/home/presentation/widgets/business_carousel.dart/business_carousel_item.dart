import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/core/widgets/dot_separator.dart';
import 'package:teiky/features/home/data/dtos/business_carousel_dto.dart';

class BusinessCarouselItem extends StatelessWidget {
  final BusinessCarouselDto businessCarouselDto;
  const BusinessCarouselItem({super.key, required this.businessCarouselDto});

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);
    const double cardSize = 280;

    return SizedBox(
      width: cardSize,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
            width: cardSize,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: Image.asset(
                businessCarouselDto.coverImageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundImage: AssetImage(businessCarouselDto.logoImageUrl),
            ),
            title: Text(businessCarouselDto.name, maxLines: 1),
            titleTextStyle: TextStyle(
              fontFamily: GoogleFonts.poppins().fontFamily,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Row(
              children: [
                Row(
                  spacing: 4,
                  children: [
                    Icon(Icons.schedule_outlined, size: 14),
                    Text(businessCarouselDto.deliveryTime),
                  ],
                ),
                DotSeparator(),
                Row(
                  spacing: 4,
                  children: [
                    Icon(Icons.motorcycle, size: 14),
                    Text(
                      'Q ${businessCarouselDto.deliveryPrice.toStringAsFixed(0)}',
                    ),
                  ],
                ),
                DotSeparator(),
                Row(
                  spacing: 4,
                  children: [
                    Icon(Icons.star, size: 14),
                    Text(businessCarouselDto.rating),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
