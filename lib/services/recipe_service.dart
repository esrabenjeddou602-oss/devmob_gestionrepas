import '../models/recipe.dart';

class RecipeService {
  final List<Recipe> _recipes = [];

  List<Recipe> getAll() => _recipes;

  void addRecipe(Recipe recipe) {
    _recipes.add(recipe);
  }

  void removeRecipe(String id) {
    _recipes.removeWhere((r) => r.id == id);
  }
}
