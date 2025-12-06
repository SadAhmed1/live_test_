import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


const String jsonString = '''
{
  "recipes": [
    {"title": "Pasta Carbonara","description": "Creamy pasta dish with bacon and cheese.","ingredients": ["spaghetti", "bacon", "egg", "cheese"]},
    {"title": "Caprese Salad","description": "Simple and refreshing salad with tomatoes, mozzarella, and basil.","ingredients": ["Tomatoes", "mozzarella", "basil"]},
    {"title": "Banana Smoothie","description": "Healthy and creamy smoothie with bananas and milk.","ingredients": ["bananas", "milk"]},
    {"title": "Chicken Stir-Fry","description": "Quick and flavorful stir-fried chicken with vegetables.","ingredients": ["chicken breast", "broccoli", "carrot", "soy sauce"]},
    {"title": "Grilled Salmon","description": "Delicious grilled salmon with lemon and herbs.","ingredients": ["salmon fillet", "lemon", "olive oil", "dill"]},
    {"title": "Vegetable Curry","description": "Spicy and aromatic vegetable curry.","ingredients": ["mixed vegetables", "coconut milk", "curry powder"]},
    {"title": "Berry Parfait","description": "Layered dessert with fresh berries and yogurt.","ingredients": ["berries", "yogurt", "granola"]}
  ]
}
''';


class Recipe {
  final String title;
  final String description;
  final List<String> ingredients;

  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'],
      description: json['description'],
      ingredients: List<String>.from(json['ingredients']),
    );
  }
}


List<Recipe> parseRecipes(String jsonStr) {
  final Map<String, dynamic> decoded = json.decode(jsonStr);
  final List<dynamic> recipesJson = decoded['recipes'];
  return recipesJson.map((json) => Recipe.fromJson(json)).toList();
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe List',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const RecipeListScreen(),
    );
  }
}

class RecipeListScreen extends StatelessWidget {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recipes = parseRecipes(jsonString);

    return Scaffold(
      appBar: AppBar(title: const Text('Recipes'),
      centerTitle: true,
      backgroundColor: Colors.teal),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe.title),
          );
        },
      ),
    );
  }
}