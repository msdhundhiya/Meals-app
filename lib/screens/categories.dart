import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/category_grid_items.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key,required this.onToggleFavorites,required this.availabaleMeals});
  final void Function(Meal meal) onToggleFavorites;
  final List<Meal> availabaleMeals;

  void _selectCategory(BuildContext context, Category categ) {
    final List<Meal> filterdMeal = availabaleMeals
        .where((meal) => meal.categories.contains(categ.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealsScreen(title: categ.title, meals: filterdMeal,onToggleFavorites: onToggleFavorites,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          for (final category in availableCategories)
            CategoryGridItems(
              categ: category,
              onTap: () => _selectCategory(context, category),
            ),
        ],
      );
  }
}
