class CategoryProductDto {
  final String name;
  final String imageUrl;
  final double price;

  const CategoryProductDto({
    required this.name,
    required this.imageUrl,
    required this.price,
  });
}

class CategoryProductsDto {
  final List<CategoryProductDto> categoryProductDtos;
  final String title;
  final String businessName;

  const CategoryProductsDto({
    required this.categoryProductDtos,
    required this.title,
    required this.businessName,
  });
}

CategoryProductsDto categoryProductsDto = CategoryProductsDto(
  businessName: 'Burger King Zona 8',
  title: 'Disfruta nuestros descuentos',
  categoryProductDtos: [
    CategoryProductDto(
      name: 'Tostadas con queso y frijoles',
      imageUrl: 'assets/images/products/tostadas.jpg',
      price: 5,
    ),
    CategoryProductDto(
      name: 'Hotcakes con chocolate y frutas',
      imageUrl: 'assets/images/products/hotcakes.jpg',
      price: 15,
    ),
    CategoryProductDto(
      name: 'Donas con manjar y mantequilla',
      imageUrl: 'assets/images/products/donas.jpg',
      price: 10,
    ),
    CategoryProductDto(
      name: 'Caldo de res con verduras y sopa de arroz',
      imageUrl: 'assets/images/products/caldo_de_res.jpeg',
      price: 20,
    ),
  ],
);

CategoryProductsDto categoryProductsDto2 = CategoryProductsDto(
  businessName: 'Pizza Hut',
  title: 'Entregas gratis en tu zona',
  categoryProductDtos: [
    CategoryProductDto(
      name: 'Caldo de res con verduras y sopa de arroz',
      imageUrl: 'assets/images/products/caldo_de_res.jpeg',
      price: 20,
    ),
    CategoryProductDto(
      name: 'Donas con manjar y mantequilla',
      imageUrl: 'assets/images/products/donas.jpg',
      price: 10,
    ),
    CategoryProductDto(
      name: 'Hotcakes con chocolate y frutas',
      imageUrl: 'assets/images/products/hotcakes.jpg',
      price: 15,
    ),
    CategoryProductDto(
      name: 'Tostadas con queso y frijoles',
      imageUrl: 'assets/images/products/tostadas.jpg',
      price: 5,
    ),
  ],
);
