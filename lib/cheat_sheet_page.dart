import 'package:flutter/material.dart';
import 'ingredient.dart';
import 'system.dart';
import 'converter.dart';

class FractionRow extends StatelessWidget {
  const FractionRow(
      {required this.label,
      required this.cups,
      required this.system,
      required this.ingredient,
      required this.showGrams,
      super.key});

  final String label;
  final double cups;
  final MeasureSystem system;
  final Ingredient ingredient;
  final bool showGrams;

  @override
  Widget build(BuildContext context) {
    double ml = cups * system.mlPerCup;
    double tbsp = ml / system.mlPerTbsp;
    String last = '${ml.toStringAsFixed(0)} ml';
    if (showGrams) {
      double grams = cups * gramsPerCupIn(ingredient, system);
      last = '${grams.toStringAsFixed(0)} g';
    }
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        SizedBox(
            width: 90.0,
            child: Text(label, style: const TextStyle(fontSize: 16.0))),
        SizedBox(
            width: 100.0,
            child: Text(tbsp.toStringAsFixed(1),
                style: const TextStyle(fontSize: 16.0))),
        SizedBox(
            width: 90.0,
            child: Text(last, style: const TextStyle(fontSize: 16.0))),
      ]),
      const SizedBox(height: 10.0),
    ]);
  }
}

class CheatSheetPage extends StatefulWidget {
  const CheatSheetPage(
      {required this.system, required this.ingredient, super.key});

  final MeasureSystem system;
  final Ingredient ingredient;

  @override
  State<CheatSheetPage> createState() => _CheatSheetPageState();
}

class _CheatSheetPageState extends State<CheatSheetPage> {
  int lastColumn = 1;
  Ingredient? picked;

  void updateIngredient(Ingredient ingredient) {
    setState(() {
      picked = ingredient;
    });
  }

  @override
  Widget build(BuildContext context) {
    Ingredient ingredient = widget.ingredient;
    if (picked != null) {
      ingredient = picked!;
    }
    MeasureSystem system = widget.system;
    bool showGrams = lastColumn == 2;
    String lastTitle = 'Milliliters';
    if (showGrams) {
      lastTitle = 'Grams';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cheat sheet'),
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
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('Last column', style: TextStyle(fontSize: 16.0)),
              Radio(
                value: 1,
                groupValue: lastColumn,
                onChanged: (val) {
                  setState(() {
                    lastColumn = val as int;
                  });
                },
              ),
              const Text('Milliliters', style: TextStyle(fontSize: 16.0)),
              Radio(
                value: 2,
                groupValue: lastColumn,
                onChanged: (val) {
                  setState(() {
                    lastColumn = val as int;
                  });
                },
              ),
              const Text('Grams', style: TextStyle(fontSize: 16.0)),
            ]),
            MyIngredientDropdown(
                show: showGrams,
                selected: ingredient,
                updateIngredient: updateIngredient),
            const SizedBox(height: 10.0),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              const SizedBox(
                  width: 90.0,
                  child: Text('Amount',
                      style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold))),
              const SizedBox(
                  width: 100.0,
                  child: Text('Tablespoons',
                      style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold))),
              SizedBox(
                  width: 90.0,
                  child: Text(lastTitle,
                      style: const TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold))),
            ]),
            const SizedBox(height: 10.0),
            FractionRow(
                label: '1 cup',
                cups: 1,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            FractionRow(
                label: '3/4 cup',
                cups: 0.75,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            FractionRow(
                label: '2/3 cup',
                cups: 2 / 3,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            FractionRow(
                label: '1/2 cup',
                cups: 0.5,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            FractionRow(
                label: '1/3 cup',
                cups: 1 / 3,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            FractionRow(
                label: '1/4 cup',
                cups: 0.25,
                system: system,
                ingredient: ingredient,
                showGrams: showGrams),
            Text(
                '1 cup = ${system.mlPerCup.toStringAsFixed(0)} ml     1 tbsp = ${system.mlPerTbsp.toStringAsFixed(2)} ml',
                style: const TextStyle(fontSize: 14.0)),
            const SizedBox(height: 10.0),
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
