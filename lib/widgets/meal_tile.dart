import 'package:flutter/material.dart';
import '../models/meal_plan.dart';

class MealTile extends StatelessWidget {
  final MealPlan mealPlan;
  const MealTile({super.key, required this.mealPlan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(mealPlan.day),
        subtitle: Text(mealPlan.recipes.map((r) => r.title).join(', ')),
      ),
    );
  }
}
