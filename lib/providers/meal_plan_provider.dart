import 'package:flutter/material.dart';
import '../models/meal_plan.dart';

class MealPlanProvider extends ChangeNotifier {
  final List<MealPlan> _mealPlans = [];

  List<MealPlan> get mealPlans => _mealPlans;

  void addMealPlan(MealPlan mealPlan) {
    _mealPlans.add(mealPlan);
    notifyListeners();
  }
}
