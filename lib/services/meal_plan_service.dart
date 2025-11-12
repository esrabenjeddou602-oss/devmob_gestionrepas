import '../models/meal_plan.dart';
import '../models/recipe.dart';

class MealPlanService {
  List<MealPlan> getSampleMealPlans(List<Recipe> recipes) {
    return [
      MealPlan(id: 'm1', day: 'Lundi', recipes: recipes),
      MealPlan(id: 'm2', day: 'Mardi', recipes: recipes),
    ];
  }
}
