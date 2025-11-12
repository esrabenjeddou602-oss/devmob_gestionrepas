import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback? onTap;

  const RecipeCard({Key? key, required this.recipe, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: recipe.imageUrl != null
            ? Image.network(recipe.imageUrl!)
            : const Icon(Icons.food_bank),
        title: Text(recipe.name),
        subtitle: Text(recipe.category),
        onTap: onTap,
      ),
    );
  }
}
