import 'package:flutter/material.dart';
import 'package:meals_app1/providers/favorites_meals.dart';
import 'package:meals_app1/screens/categories.dart';
import 'package:meals_app1/screens/filters.dart';
import 'package:meals_app1/widgets/main_drawer.dart';
import 'package:meals_app1/screens/meals_screen.dart';
import 'package:meals_app1/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app1/providers/filters_provider.dart';

Map<Filters, bool> initialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegan: false,
  Filters.vegetarian: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  List<Meal> meals = [];
  Map<Filters, bool> selectedFilters = initialFilters;
  int _pageIndex = 0;
  void drawerFunction(String str) async {
    Navigator.of(context).pop();
    if (str == 'filters') {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => FiltersScreen()));
    }
  }

  void _changeIndex(index) {
    setState(() {
      _pageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(filteredProvider);
    Widget content = CategoriesScreen(filteredMeals: meals);
    String title = 'Categories';
    if (_pageIndex == 1) {
      content = MealsScreen(meals: ref.watch(favoritesProvider));
      title = 'Favorites';
    }
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: content,
      drawer: MainDrawer(function: drawerFunction),
      bottomNavigationBar: BottomNavigationBar(
        onTap: _changeIndex,
        currentIndex: _pageIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favourites'),
        ],
      ),
    );
  }
}
