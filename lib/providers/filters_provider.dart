import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app1/providers/meals_providers.dart';

enum Filters { glutenFree, vegan, vegetarian, lactoseFree }

class FiltersNotifier extends StateNotifier<Map<Filters, bool>> {
  FiltersNotifier()
    : super({
        Filters.glutenFree: false,
        Filters.lactoseFree: false,
        Filters.vegan: false,
        Filters.vegetarian: false,
      });

  void setFilters(Map<Filters, bool> val) {
    state = val;
  }

  void setFilter(Filters filter, bool val) {
    state = {...state, filter: val};
  }
}

final filtersProvider =
    StateNotifierProvider<FiltersNotifier, Map<Filters, bool>>(
      (ref) => FiltersNotifier(),
    );

final filteredProvider = Provider((ref) {
  final activeFilters = ref.watch(filtersProvider);
  final initialMeals = ref.watch(mealsProvider);

  return initialMeals.where((meal) {
    if (activeFilters[Filters.vegan]! && !meal.isVegan) return false;
    if (activeFilters[Filters.vegetarian]! && !meal.isVegetarian) return false;
    if (activeFilters[Filters.lactoseFree]! && !meal.isLactoseFree)
      return false;
    if (activeFilters[Filters.glutenFree]! && !meal.isGlutenFree) return false;
    return true;
  }).toList();
});
