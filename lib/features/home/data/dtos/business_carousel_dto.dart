class BusinessCarouselDto {
  final String name;
  final String coverImageUrl;
  final String logoImageUrl;
  final String rating;
  final String deliveryTime;
  final double deliveryPrice;

  const BusinessCarouselDto({
    required this.name,
    required this.coverImageUrl,
    required this.logoImageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryPrice,
  });
}

class BusinessesCarouselDto {
  final List<BusinessCarouselDto> businessCarouselDtos;
  final String title;

  const BusinessesCarouselDto({
    required this.businessCarouselDtos,
    required this.title,
  });
}

BusinessesCarouselDto businessesCarouselDto = BusinessesCarouselDto(
  title: 'Mismo precio de local',
  businessCarouselDtos: [
    BusinessCarouselDto(
      name: 'Burger King Zona 8',
      coverImageUrl: 'assets/images/covers/burger_king_cover.jpeg',
      logoImageUrl: 'assets/images/logos/burger_king.png',
      rating: '4.9',
      deliveryTime: '15-20 min',
      deliveryPrice: 5,
    ),
    BusinessCarouselDto(
      name: 'Dominos Pizza',
      coverImageUrl: 'assets/images/covers/dominos_cover.jpg',
      logoImageUrl: 'assets/images/logos/dominos.webp',
      rating: '3.8',
      deliveryTime: '35-50 min',
      deliveryPrice: 13,
    ),
    BusinessCarouselDto(
      name: 'Mc Donalds',
      coverImageUrl: 'assets/images/covers/mc_donalds_cover.webp',
      logoImageUrl: 'assets/images/logos/mc_donalds.png',
      rating: '5',
      deliveryTime: '30-40 min',
      deliveryPrice: 5,
    ),
    BusinessCarouselDto(
      name: 'Pizza Hut',
      coverImageUrl: 'assets/images/covers/pizza_hut_cover.jpg',
      logoImageUrl: 'assets/images/logos/pizza_hut.png',
      rating: '3.9',
      deliveryTime: '10-15 min',
      deliveryPrice: 15,
    ),
    BusinessCarouselDto(
      name: 'Pollo Campero',
      coverImageUrl: 'assets/images/covers/pollo_campero_cover.jpeg',
      logoImageUrl: 'assets/images/logos/pollo_campero.png',
      rating: '4.2',
      deliveryTime: '20-30 min',
      deliveryPrice: 25,
    ),
    BusinessCarouselDto(
      name: 'Taco Bell',
      coverImageUrl: 'assets/images/covers/taco_bell_cover.jpg',
      logoImageUrl: 'assets/images/logos/taco_bell.png',
      rating: '3.5',
      deliveryTime: '25-30 min',
      deliveryPrice: 17,
    ),
  ],
);

BusinessesCarouselDto businessesCarouselDto2 = BusinessesCarouselDto(
  title: 'Entregas sin recargo',
  businessCarouselDtos: [
    BusinessCarouselDto(
      name: 'Taco Bell',
      coverImageUrl: 'assets/images/covers/taco_bell_cover.jpg',
      logoImageUrl: 'assets/images/logos/taco_bell.png',
      rating: '3.5',
      deliveryTime: '25-30 min',
      deliveryPrice: 0,
    ),
    BusinessCarouselDto(
      name: 'Pollo Campero',
      coverImageUrl: 'assets/images/covers/pollo_campero_cover.jpeg',
      logoImageUrl: 'assets/images/logos/pollo_campero.png',
      rating: '4.2',
      deliveryTime: '20-30 min',
      deliveryPrice: 0,
    ),
    BusinessCarouselDto(
      name: 'Pizza Hut',
      coverImageUrl: 'assets/images/covers/pizza_hut_cover.jpg',
      logoImageUrl: 'assets/images/logos/pizza_hut.png',
      rating: '3.9',
      deliveryTime: '10-15 min',
      deliveryPrice: 0,
    ),
    BusinessCarouselDto(
      name: 'Mc Donalds',
      coverImageUrl: 'assets/images/covers/mc_donalds_cover.webp',
      logoImageUrl: 'assets/images/logos/mc_donalds.png',
      rating: '5',
      deliveryTime: '30-40 min',
      deliveryPrice: 0,
    ),
    BusinessCarouselDto(
      name: 'Dominos Pizza',
      coverImageUrl: 'assets/images/covers/dominos_cover.jpg',
      logoImageUrl: 'assets/images/logos/dominos.webp',
      rating: '3.8',
      deliveryTime: '35-50 min',
      deliveryPrice: 0,
    ),
    BusinessCarouselDto(
      name: 'Burger King Zona 8',
      coverImageUrl: 'assets/images/covers/burger_king_cover.jpeg',
      logoImageUrl: 'assets/images/logos/burger_king.png',
      rating: '4.9',
      deliveryTime: '15-20 min',
      deliveryPrice: 0,
    ),
  ],
);
