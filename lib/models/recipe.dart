// lib/models/recipe.dart

class Ingredient {
  final String name;
  final double quantity;
  final String unit;

  Ingredient({
    required this.name,
    required this.quantity,
    required this.unit,
  });
}

class Recipe {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<Ingredient> ingredients;
  final String imageUrl;

  Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.imageUrl,
  });
}
