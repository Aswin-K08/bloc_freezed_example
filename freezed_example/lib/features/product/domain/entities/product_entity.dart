class ProductEntity {
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String image;
  String? quantity;
  ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
    this.quantity,
  });
}
