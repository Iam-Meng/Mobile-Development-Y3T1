import 'package:recipe_app/models/ingredient.dart';

import '../models/recipe.dart';

class RecipeService {
  final List<Recipe> recipes = [
    Recipe(
      ingredients: [Ingredient.egg, Ingredient.cheese],
      minutes: 10,
      title: 'Omelette',
    ),
    Recipe(
      ingredients: [Ingredient.rice, Ingredient.egg],
      minutes: 30,
      title: 'Fried rice',
    ),
    Recipe(
      ingredients: [Ingredient.beef, Ingredient.carrot, Ingredient.onion],
      minutes: 90,
      title: 'Beef stew',
    ),
  ];

  void addRecipe(Recipe recipe) => recipes.add(recipe);
}
