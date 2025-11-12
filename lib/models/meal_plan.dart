import 'recipe.dart';

class MealPlan {
  final String id;
  final String day;
  final List<Recipe> recipes;

  MealPlan({
    required this.id,
    required this.day,
    required this.recipes,
  });
}
