import 'package:flutter/material.dart';
import '../data/recipes_data.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепты'),
      ),
      body: ListView.builder(
        itemCount: recipesData.length,
        itemBuilder: (context, index) {
          final recipe = recipesData[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                recipe["image"]!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(recipe["title"]!),
              subtitle: Text("КБЖУ: ${recipe["kcal"]} ккал"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Открываем экран деталей в модальном BottomSheet
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => RecipeDetail(recipe: recipe),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Детальный экран рецепта
class RecipeDetail extends StatelessWidget {
  final Map<String, String> recipe;

  const RecipeDetail({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    final ingredients = recipe['ingredients']!.split(', ');
    final steps = recipe['steps']!.split('\n');

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.8,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) => SingleChildScrollView(
        controller: controller,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recipe['image'] != null)
              Image.network(recipe['image']!, height: 200, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(
              'КБЖУ: ${recipe['kcal']} ккал, белки: ${recipe['proteins']}, жиры: ${recipe['fats']}, углеводы: ${recipe['carbs']}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Ингредиенты:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...ingredients.map((i) => Text('• $i')),
            const SizedBox(height: 16),
            const Text('Шаги приготовления:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...steps.asMap().entries.map((e) => Text('${e.key + 1}. ${e.value}')),
          ],
        ),
      ),
    );
  }
} 
