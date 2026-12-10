import 'package:flutter/material.dart';

import '../../models/meal.dart';

class MealDetailPage extends StatelessWidget {
  const MealDetailPage({super.key, required this.meal});
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: ListView(
        children: [
          Image.network(
            meal.thumbnail,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const SizedBox(height: 240, child: Icon(Icons.restaurant, size: 64)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: Text(meal.category)),
                    Chip(label: Text(meal.area)),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Bahan', style: textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final item in meal.ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text('• $item'),
                  ),
                const SizedBox(height: 16),
                Text('Cara membuat', style: textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(meal.instructions),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
