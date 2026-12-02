import 'package:flutter/material.dart';
import 'ingredient.dart';
import 'system.dart';

class ConversionType {
  String name;
  String unitA;
  String unitB;
  bool usesIngredient;

  ConversionType(this.name, this.unitA, this.unitB, this.usesIngredient);

  String inputUnit(int direction) {
    if (direction == 1) {
      return unitA;
    }
    return unitB;
  }

  String outputUnit(int direction) {
    if (direction == 1) {
      return unitB;
    }
    return unitA;
  }

  @override
  String toString() {
    return name;
  }
}

List<ConversionType> types = [
  ConversionType('Cups and grams', 'grams', 'cups', true),
  ConversionType(
      'Tablespoons and milliliters', 'tablespoons', 'milliliters', false)
];

class MyTypeDropdown extends StatefulWidget {
  const MyTypeDropdown(
      {required this.selected, required this.updateType, super.key});

  final ConversionType selected;

  final Function(ConversionType) updateType;

  @override
  State<MyTypeDropdown> createState() => _MyTypeDropdownState();
}

class _MyTypeDropdownState extends State<MyTypeDropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
        width: 230.0,
        initialSelection: widget.selected,
        onSelected: (type) {
          setState(() {
            widget.updateType(type as ConversionType);
          });
        },
        dropdownMenuEntries: types
            .map<DropdownMenuEntry<ConversionType>>((ConversionType t) {
          return DropdownMenuEntry(value: t, label: t.toString());
        }).toList());
  }
}

double gramsPerCupIn(Ingredient ingredient, MeasureSystem system) {
  return ingredient.gramsPerCup * system.mlPerCup / systems[0].mlPerCup;
}

double convert(ConversionType type, int direction, double value,
    Ingredient ingredient, MeasureSystem system) {
  if (type.usesIngredient) {
    double perCup = gramsPerCupIn(ingredient, system);
    if (direction == 1) {
      return value / perCup;
    }
    return value * perCup;
  }
  if (direction == 1) {
    return value * system.mlPerTbsp;
  }
  return value / system.mlPerTbsp;
}

String explain(ConversionType type, int direction, double value, double result,
    Ingredient ingredient, MeasureSystem system, int decimals) {
  String v = value.toStringAsFixed(decimals);
  String r = result.toStringAsFixed(decimals);
  if (type.usesIngredient) {
    String perCup = gramsPerCupIn(ingredient, system).toStringAsFixed(decimals);
    if (direction == 1) {
      return '$v g ÷ $perCup g per cup = $r cups';
    }
    return '$v cups × $perCup g per cup = $r g';
  }
  String perTbsp = system.mlPerTbsp.toStringAsFixed(decimals);
  if (direction == 1) {
    return '$v tbsp × $perTbsp ml per tbsp = $r ml';
  }
  return '$v ml ÷ $perTbsp ml per tbsp = $r tbsp';
}
