# Cooking Converter

A Flutter mobile app that converts common cooking measurements. It is
**ingredient-aware**: a cup of flour and a cup of honey weigh different amounts,
so the app uses a per-ingredient weight when converting between grams and cups.

Course: CSCI410 Mobile Application – Project 1
GitHub: _(add repository link here)_

## Pages
The first page is the converter. Three buttons at the bottom open the other
pages with `Navigator.push`. Each of them has a back button (`Navigator.pop`).

| Page | What it does |
|------|--------------|
| **Home** | The converter: pick the type, the direction, the ingredient and the system, then type an amount |
| **Ingredients** | All 13 ingredients with grams per cup and per tablespoon |
| **Cheat sheet** | Cup fractions (1 cup, 3/4, 2/3, 1/2, 1/3, 1/4) in tablespoons, milliliters or grams |
| **History** | The conversions made with the Convert button (latest 10 shown) |

## Features
- Grams → Cups and Cups → Grams (13 ingredients to choose from)
- Tablespoons → Milliliters and Milliliters → Tablespoons
- **Radio buttons** to pick the direction of the conversion
- **Dropdown menus** for the conversion type, the ingredient and the measuring
  system (US or metric cups)
- **Checkboxes**: round to 2 decimals, and show the formula behind the answer
- Input validation (empty, non-numeric, negative values) with `try`/`catch`
- **No database**: the ingredient data is a list in code and the history only
  lives in memory until the app is closed

## Project structure
| File | Responsibility |
|------|----------------|
| `lib/main.dart` | App entry point (`MyApp`) |
| `lib/home.dart` | Page 1, the converter |
| `lib/ingredients_page.dart` | Page 2, the ingredient list |
| `lib/cheat_sheet_page.dart` | Page 3, the cup fractions table |
| `lib/history_page.dart` | Page 4, the history list (and the global `history` list) |
| `lib/ingredient.dart` | `Ingredient` class, `ingredients` list, ingredient dropdown |
| `lib/system.dart` | `MeasureSystem` class, `systems` list, system dropdown |
| `lib/converter.dart` | `ConversionType` class, `types` list, type dropdown, the formulas |

## How to run
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Open this folder in Android Studio and run `flutter pub get`
3. Start an emulator and run the app

## Notes
Conversions use US measures by default (1 cup = 236.588 ml, 1 tbsp = 14.7868 ml).
The metric option uses 1 cup = 250 ml and 1 tbsp = 15 ml, and scales the
ingredient weights to match the bigger cup.
Ingredient weights are standard baking approximations.
