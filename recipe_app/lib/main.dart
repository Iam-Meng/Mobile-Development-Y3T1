import 'package:flutter/material.dart';

import 'services/recipe_service.dart';
import 'ui/screens/recipes_screen.dart';

void main() {
  final reciepService = RecipeService();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipesScreen(recipeService: reciepService),
    ),
  );
}
