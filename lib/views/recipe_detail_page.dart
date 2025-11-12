import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;

  RecipeDetailPage({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Description: ${recipe.description}'),
            SizedBox(height: 10),
            Text('Ingrédients:'),
            ...recipe.ingredients.map((i) => Text('${i.quantity} ${i.unit} ${i.name}')),
            SizedBox(height: 10),
            Text('Étapes:'),
            ...recipe.steps.map((s) => Text('- $s')),
          ],
        ),
      ),
    );
  }
}
