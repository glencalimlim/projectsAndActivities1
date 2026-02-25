class FoodModel {
  final String name;
  final int calories;
  final String imageUrl;
  final String recipe; // <-- added this

  FoodModel({
    required this.name,
    required this.calories,
    required this.imageUrl,
    required this.recipe, // <-- added this
  });
}
