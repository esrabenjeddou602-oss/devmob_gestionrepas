// lib/views/add_recipe_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

class AddRecipePage extends StatefulWidget {
  const AddRecipePage({super.key});

  @override
  _AddRecipePageState createState() => _AddRecipePageState();
}

class _AddRecipePageState extends State<AddRecipePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final List<Ingredient> _ingredients = [];

  void _addIngredient() {
    showDialog(
      context: context,
      builder: (context) {
        final nameController = TextEditingController();
        final quantityController = TextEditingController();
        final unitController = TextEditingController();

        return AlertDialog(
          title: const Text('Ajouter un ingrédient'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Nom')),
              TextField(controller: quantityController, decoration: const InputDecoration(labelText: 'Quantité')),
              TextField(controller: unitController, decoration: const InputDecoration(labelText: 'Unité')),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                final name = nameController.text;
                final quantity = double.tryParse(quantityController.text) ?? 0;
                final unit = unitController.text;

                if (name.isNotEmpty && unit.isNotEmpty && quantity > 0) {
                  setState(() {
                    _ingredients.add(Ingredient(name: name, quantity: quantity, unit: unit));
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  void _saveRecipe() {
    if (_formKey.currentState!.validate()) {
      final recipe = Recipe(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        category: _categoryController.text,
        description: _descriptionController.text,
        ingredients: _ingredients,
        imageUrl: _imageUrlController.text.isNotEmpty
            ? _imageUrlController.text
            : 'https://via.placeholder.com/150',
      );

      context.read<RecipeProvider>().addRecipe(recipe);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter une recette')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nom de la recette'),
                  validator: (value) => value!.isEmpty ? 'Veuillez entrer un nom' : null,
                ),
                TextFormField(
                  controller: _categoryController,
                  decoration: const InputDecoration(labelText: 'Catégorie'),
                  validator: (value) => value!.isEmpty ? 'Veuillez entrer une catégorie' : null,
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (value) => value!.isEmpty ? 'Veuillez entrer une description' : null,
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: const InputDecoration(labelText: 'Image URL'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _addIngredient,
                  child: const Text('Ajouter un ingrédient'),
                ),
                const SizedBox(height: 10),
                if (_ingredients.isNotEmpty)
                  Column(
                    children: _ingredients
                        .map((i) => ListTile(
                              title: Text('${i.name} - ${i.quantity} ${i.unit}'),
                            ))
                        .toList(),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveRecipe,
                  child: const Text('Enregistrer la recette'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
