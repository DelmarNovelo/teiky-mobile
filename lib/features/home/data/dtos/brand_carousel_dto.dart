class BrandCarouselDto {
  final String name;
  final String imageUrl;

  const BrandCarouselDto({required this.name, required this.imageUrl});
}

List<BrandCarouselDto> brandCarouselDtos = [
  BrandCarouselDto(
    name: 'Burger King Zona 8',
    imageUrl: 'assets/images/logos/burger_king.png',
  ),
  BrandCarouselDto(
    name: 'Dominos Pizza',
    imageUrl: 'assets/images/logos/dominos.webp',
  ),
  BrandCarouselDto(
    name: 'Mc Donalds',
    imageUrl: 'assets/images/logos/mc_donalds.png',
  ),
  BrandCarouselDto(
    name: 'Pizza Hut',
    imageUrl: 'assets/images/logos/pizza_hut.png',
  ),
  BrandCarouselDto(
    name: 'Pollo Campero',
    imageUrl: 'assets/images/logos/pollo_campero.png',
  ),
  BrandCarouselDto(
    name: 'Taco Bell',
    imageUrl: 'assets/images/logos/taco_bell.png',
  ),
];
