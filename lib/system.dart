import 'package:flutter/material.dart';

class MeasureSystem {
  String name;
  double mlPerCup;
  double mlPerTbsp;

  MeasureSystem(this.name, this.mlPerCup, this.mlPerTbsp);

  @override
  String toString() {
    return name;
  }
}

List<MeasureSystem> systems = [
  MeasureSystem('US (1 cup = 237 ml)', 236.588, 14.7868),
  MeasureSystem('Metric (1 cup = 250 ml)', 250, 15)
];

class MySystemDropdown extends StatefulWidget {
  const MySystemDropdown(
      {required this.selected, required this.updateSystem, super.key});

  final MeasureSystem selected;

  final Function(MeasureSystem) updateSystem;

  @override
  State<MySystemDropdown> createState() => _MySystemDropdownState();
}

class _MySystemDropdownState extends State<MySystemDropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownMenu(
        width: 230.0,
        initialSelection: widget.selected,
        onSelected: (system) {
          setState(() {
            widget.updateSystem(system as MeasureSystem);
          });
        },
        dropdownMenuEntries:
            systems.map<DropdownMenuEntry<MeasureSystem>>((MeasureSystem s) {
          return DropdownMenuEntry(value: s, label: s.toString());
        }).toList());
  }
}
