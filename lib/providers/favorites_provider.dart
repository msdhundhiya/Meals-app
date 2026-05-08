import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/providers/filter_provider.dart';
import 'package:meals/providers/meals_provider.dart';

class FavoritesMealsNotifier extends StateNotifier<List<Meal>>{
      FavoritesMealsNotifier() : super([]);

      bool toggleFavoriteMealStatus(Meal meal){
        final MealIsFavorite = state.contains(meal);
        if(MealIsFavorite){
          state = state.where((m) => m.id != meal.id).toList();
          return false;
        }else{
          state = [...state,meal];
          return true;
        }
        

      }

}
final FavMealsProviders = StateNotifierProvider<FavoritesMealsNotifier,List<Meal>>((ref){
  return FavoritesMealsNotifier();
}) ;

final filtersmealsprovider = Provider(
  (ref){
    final meals = ref.watch(meals_provider);
    final activeFilters =ref.watch(filterProvider);
    return meals.where((meal) {
      if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
        return false;
      }
      if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
        return false;
      }
      if (activeFilters[Filter.vegan]! && !meal.isVegan) {
        return false;
      }
      if (activeFilters[Filter.vegetarian]! && !meal.isVegetarian) {
        return false;
      }
      return true;
    }).toList();
  }
);