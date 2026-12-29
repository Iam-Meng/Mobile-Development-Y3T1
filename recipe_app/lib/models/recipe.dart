import 'ingredient.dart';

class Recipe {
  final String title;
  final int minutes;
  final List<Ingredient> ingredients;

  const Recipe({
    required this.ingredients,
    required this.minutes,
    required this.title,
  });
}
