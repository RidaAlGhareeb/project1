import 'package:flutter/material.dart';

List<String> history = [];

void addToHistory(String line) {
  if (history.length == 0 || history[history.length - 1] != line) {
    history.add(line);
  }
}

class HistoryLine extends StatelessWidget {
  const HistoryLine({required this.index, super.key});

  final int index;

  @override
  Widget build(BuildContext context) {
    String text = '';
    if (index >= 0) {
      text = history[index];
    }
    return Text(text, style: const TextStyle(fontSize: 14.0));
  }
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10.0),
            Text('${history.length} conversions this session',
                style: const TextStyle(fontSize: 18.0)),
            const SizedBox(height: 10.0),
            Text(history.length == 0 ? 'Nothing here yet.' : '',
                style: const TextStyle(fontSize: 14.0)),
            HistoryLine(index: history.length - 1),
            HistoryLine(index: history.length - 2),
            HistoryLine(index: history.length - 3),
            HistoryLine(index: history.length - 4),
            HistoryLine(index: history.length - 5),
            HistoryLine(index: history.length - 6),
            HistoryLine(index: history.length - 7),
            HistoryLine(index: history.length - 8),
            HistoryLine(index: history.length - 9),
            HistoryLine(index: history.length - 10),
            const SizedBox(height: 10.0),
            ElevatedButton(
                onPressed: () {
                  setState(() {
                    history = [];
                  });
                },
                child: const Text('CLEAR ALL',
                    style: TextStyle(fontSize: 20.0))),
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
