import 'package:flutter/material.dart';
import 'ingredient.dart';
import 'system.dart';
import 'converter.dart';
import 'ingredients_page.dart';
import 'cheat_sheet_page.dart';
import 'history_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controllerAmount = TextEditingController();

  ConversionType type = types[0];
  int direction = 1;
  Ingredient ingredient = ingredients[0];
  MeasureSystem system = systems[0];
  bool roundTo2 = true;
  bool showFormula = true;

  String message = '';
  String question = '';
  String answer = '';
  String formula = '';

  @override
  void dispose() {
    _controllerAmount.dispose();
    super.dispose();
  }

  void updateType(ConversionType t) {
    setState(() {
      type = t;
      direction = 1;
    });
    calculate(false);
  }

  void updateDirection(int d) {
    setState(() {
      direction = d;
    });
    calculate(false);
  }

  void updateIngredient(Ingredient i) {
    setState(() {
      ingredient = i;
    });
    calculate(false);
  }

  void updateSystem(MeasureSystem s) {
    setState(() {
      system = s;
    });
    calculate(false);
  }

  bool calculate(bool fromButton) {
    double value = 0;
    try {
      value = double.parse(_controllerAmount.text.trim());
    } catch (e) {
      setState(() {
        question = '';
        answer = '';
        formula = '';
        message = fromButton ? 'Please enter a valid number' : '';
      });
      return false;
    }
    if (value < 0) {
      setState(() {
        question = '';
        answer = '';
        formula = '';
        message = 'Amount cannot be negative';
      });
      return false;
    }

    int decimals = roundTo2 ? 2 : 4;
    double result = convert(type, direction, value, ingredient, system);
    setState(() {
      message = '';
      question = '${value.toStringAsFixed(decimals)} ${type.inputUnit(direction)}';
      if (type.usesIngredient) {
        question = '$question of ${ingredient.name}';
      }
      answer = '${result.toStringAsFixed(decimals)} ${type.outputUnit(direction)}';
      formula = showFormula
          ? explain(type, direction, value, result, ingredient, system, decimals)
          : '';
    });
    return true;
  }

  void convertPressed() {
    bool ok = calculate(true);
    if (ok) {
      addToHistory('$question = $answer');
    }
  }

  void openIngredients() {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => IngredientsPage(system: system)));
  }

  void openCheatSheet() {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) =>
            CheatSheetPage(system: system, ingredient: ingredient)));
  }

  void openHistory() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const HistoryPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Cooking Converter'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
            child: Column(children: [
          const SizedBox(height: 10.0),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Type', style: TextStyle(fontSize: 16.0)),
            const SizedBox(width: 10.0),
            MyTypeDropdown(selected: type, updateType: updateType)
          ]),
          const SizedBox(height: 10.0),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Radio(
              value: 1,
              groupValue: direction,
              onChanged: (val) {
                updateDirection(val as int);
              },
            ),
            Text('${type.unitA} → ${type.unitB}',
                style: const TextStyle(fontSize: 16.0)),
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Radio(
              value: 2,
              groupValue: direction,
              onChanged: (val) {
                updateDirection(val as int);
              },
            ),
            Text('${type.unitB} → ${type.unitA}',
                style: const TextStyle(fontSize: 16.0)),
          ]),
          MyIngredientDropdown(
              show: type.usesIngredient,
              selected: ingredient,
              updateIngredient: updateIngredient),
          const SizedBox(height: 10.0),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('System', style: TextStyle(fontSize: 16.0)),
            const SizedBox(width: 10.0),
            MySystemDropdown(selected: system, updateSystem: updateSystem)
          ]),
          const SizedBox(height: 10.0),
          SizedBox(
            width: 250.0,
            height: 50.0,
            child: TextField(
              controller: _controllerAmount,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 18.0),
              decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Amount in ${type.inputUnit(direction)}'),
              onChanged: (text) {
                calculate(false);
              },
              onSubmitted: (text) {
                convertPressed();
              },
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Round to 2 decimals',
                style: TextStyle(fontSize: 16.0)),
            Checkbox(
                value: roundTo2,
                onChanged: (bool? value) {
                  setState(() {
                    roundTo2 = value as bool;
                  });
                  calculate(false);
                })
          ]),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Show the formula', style: TextStyle(fontSize: 16.0)),
            Checkbox(
                value: showFormula,
                onChanged: (bool? value) {
                  setState(() {
                    showFormula = value as bool;
                  });
                  calculate(false);
                })
          ]),
          ElevatedButton(
              onPressed: convertPressed,
              child: const Text('CONVERT', style: TextStyle(fontSize: 20.0))),
          const SizedBox(height: 10.0),
          Text(message,
              style: const TextStyle(fontSize: 16.0)),
          Text(question, style: const TextStyle(fontSize: 16.0)),
          Text(answer,
              style: const TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.lightGreen)),
          Text(formula, style: const TextStyle(fontSize: 14.0)),
          const SizedBox(height: 10.0),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            ElevatedButton(
                onPressed: openIngredients,
                child:
                    const Text('Ingredients', style: TextStyle(fontSize: 12.0))),
            ElevatedButton(
                onPressed: openCheatSheet,
                child:
                    const Text('Cheat sheet', style: TextStyle(fontSize: 12.0))),
            ElevatedButton(
                onPressed: openHistory,
                child: const Text('History', style: TextStyle(fontSize: 12.0))),
          ])
        ])));
  }
}
