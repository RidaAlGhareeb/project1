import 'package:flutter/material.dart';

class Ingredient {
  String name;
  double gramsPerCup;

  Ingredient(this.name, this.gramsPerCup);

  @override
  String toString() {
    return name;
  }
}

List<Ingredient> ingredients = [
  Ingredient('Water', 237),
  Ingredient('Milk', 244),
  Ingredient('All-purpose flour', 125),
  Ingredient('Granulated sugar', 200),
  Ingredient('Brown sugar (packed)', 213),
  Ingredient('Powdered sugar', 120),
  Ingredient('Butter', 227),
  Ingredient('Honey', 340),
  Ingredient('Olive oil', 216),
  Ingredient('Uncooked rice', 185),
  Ingredient('Rolled oats', 90),
  Ingredient('Cocoa powder', 85),
  Ingredient('Table salt', 288)
];

class MyIngredientDropdown extends StatefulWidget {
  const MyIngredientDropdown(
      {required this.show,
      required this.selected,
      required this.updateIngredient,
      super.key});

  final bool show;
  final Ingredient selected;

  final Function(Ingredient) updateIngredient;

  @override
  State<MyIngredientDropdown> createState() => _MyIngredientDropdownState();
}

class _MyIngredientDropdownState extends State<MyIngredientDropdown> {
  @override
  Widget build(BuildContext context) {
    if (widget.show) {
      return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('Ingredient', style: TextStyle(fontSize: 16.0)),
        const SizedBox(width: 10.0),
        DropdownMenu(
            width: 230.0,
            initialSelection: widget.selected,
            onSelected: (ingredient) {
              setState(() {
                widget.updateIngredient(ingredient as Ingredient);
              });
            },
            dropdownMenuEntries:
                ingredients.map<DropdownMenuEntry<Ingredient>>((Ingredient i) {
              return DropdownMenuEntry(value: i, label: i.toString());
            }).toList())
      ]);
    }
    return const SizedBox(height: 0.0);
  }
}
