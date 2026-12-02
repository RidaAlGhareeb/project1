import 'package:flutter/material.dart';
import 'ingredient.dart';
import 'system.dart';
import 'converter.dart';

class IngredientRow extends StatelessWidget {
  const IngredientRow(
      {required this.ingredient, required this.system, super.key});

  final Ingredient ingredient;
  final MeasureSystem system;

  @override
  Widget build(BuildContext context) {
    double perCup = gramsPerCupIn(ingredient, system);

    double perTbsp = perCup * system.mlPerTbsp / system.mlPerCup;
    return Column(children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(
              width: 150.0,
              child: Text(ingredient.name,
                  style: const TextStyle(fontSize: 14.0))),
          SizedBox(
              width: 80.0,
              child: Text('${perCup.toStringAsFixed(0)} g/cup',
                  style: const TextStyle(fontSize: 14.0))),
          SizedBox(
              width: 80.0,
              child: Text('${perTbsp.toStringAsFixed(1)} g/tbsp',
                  style: const TextStyle(fontSize: 14.0))),
        ],
      ),
      const SizedBox(height: 8.0),
    ]);
  }
}

class IngredientsPage extends StatelessWidget {
  const IngredientsPage({required this.system, super.key});

  final MeasureSystem system;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingredients'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10.0),
            Text('Measuring system: ${system.name}',
                style: const TextStyle(fontSize: 16.0)),
            const SizedBox(height: 10.0),
            IngredientRow(ingredient: ingredients[0], system: system),
            IngredientRow(ingredient: ingredients[1], system: system),
            IngredientRow(ingredient: ingredients[2], system: system),
            IngredientRow(ingredient: ingredients[3], system: system),
            IngredientRow(ingredient: ingredients[4], system: system),
            IngredientRow(ingredient: ingredients[5], system: system),
            IngredientRow(ingredient: ingredients[6], system: system),
            IngredientRow(ingredient: ingredients[7], system: system),
            IngredientRow(ingredient: ingredients[8], system: system),
            IngredientRow(ingredient: ingredients[9], system: system),
            IngredientRow(ingredient: ingredients[10], system: system),
            IngredientRow(ingredient: ingredients[11], system: system),
            IngredientRow(ingredient: ingredients[12], system: system),
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.navigate_before, size: 50))
          ],
        ),
      ),
    );
  }
}
