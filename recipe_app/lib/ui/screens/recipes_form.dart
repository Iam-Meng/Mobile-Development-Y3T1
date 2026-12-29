import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/ingredient.dart';
import '../../models/recipe.dart';

class RecipesForm extends StatefulWidget {
  const RecipesForm({super.key});

  @override
  State<RecipesForm> createState() => _RecipesFormState();
}

class _RecipesFormState extends State<RecipesForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _minutesController = TextEditingController();
  final Set<Ingredient> _selectedIngredients = {};

  @override
  void dispose() {
    _titleController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  void _createRecipe() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedIngredients.isEmpty) return;

    Navigator.pop(
      context,
      Recipe(
        title: _titleController.text.trim(),
        minutes: int.parse(_minutesController.text.trim()),
        ingredients: _selectedIngredients.toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add a recipe',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Recipe title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a recipe title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _minutesController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Cooking time (minutes)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final minutes = int.tryParse(value?.trim() ?? '');
                  if (minutes == null || minutes < 1) {
                    return 'Enter a valid cooking time';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Ingredients',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: Ingredient.values.map((ingredient) {
                  final selected = _selectedIngredients.contains(ingredient);
                  return FilterChip(
                    selected: selected,
                    label: Text('${ingredient.emoji} ${ingredient.label}'),
                    onSelected: (isSelected) {
                      setState(() {
                        if (isSelected) {
                          _selectedIngredients.add(ingredient);
                        } else {
                          _selectedIngredients.remove(ingredient);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              if (_selectedIngredients.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Select at least one ingredient',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _selectedIngredients.isEmpty
                        ? null
                        : _createRecipe,
                    child: const Text('Create'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
