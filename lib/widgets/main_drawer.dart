import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.function});

  final void Function(String message) function;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.onPrimary,
                  Theme.of(context).colorScheme.onPrimary.withOpacity(0.6),
                ],
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.fastfood, size: 17),
                SizedBox(width: 16),
                Text(
                  'Cookin Up!',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            onTap: () {
              function('meals');
            },
            leading: Icon(Icons.restaurant, size: 15),
            title: Text(
              'Meals',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                fontSize: 15,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
          ListTile(
            onTap: () {
              function('filters');
            },
            leading: Icon(Icons.settings, size: 15),
            title: Text(
              'Filters',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                fontSize: 15,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
