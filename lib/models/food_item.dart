class FoodItem {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final String prepTime;
  final String description;
  final bool isPopular;
  bool isFavorite;

  FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.prepTime,
    required this.description,
    this.isPopular = false,
    this.isFavorite = false,
  });
}
