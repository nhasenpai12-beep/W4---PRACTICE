import 'package:flutter/material.dart';

enum ColorType { red, green, yellow, blue }

extension ColorTypeExtension on ColorType {
  Color get color {
    switch (this) {
      case ColorType.red:
        return Colors.red;
      case ColorType.green:
        return Colors.green;
      case ColorType.yellow:
        return Colors.yellow;
      case ColorType.blue:
        return Colors.blue;
    }
  }
}

final colorService = ColorService();

class ColorService extends ChangeNotifier {

  final Map<ColorType, int> _taps = {
    for (final type in ColorType.values) type: 0,
  };

  Map<ColorType, int> get taps => Map.unmodifiable(_taps);

  void increment(ColorType type) {
    _taps[type] = (_taps[type] ?? 0) + 1;
    notifyListeners();
  }
}

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0 ? const ColorTapsScreen() : const StatisticsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: 'Taps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Taps')),
      // Q1: ListenableBuilder – no props drilled down
      body: ListenableBuilder(
        listenable: colorService,
        builder: (context, _) {
          return Column(
            children: [
              // Q2: iterates over every ColorType automatically
              for (final type in ColorType.values) ColorTap(type: type),
            ],
          );
        },
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final ColorType type;

  const ColorTap({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final tapCount = colorService.taps[type] ?? 0;
    return GestureDetector(
      onTap: () => colorService.increment(type),
      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: type.color,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        height: 100,
        child: Center(
          child: Text(
            'Taps: $tapCount',
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      // Q1: ListenableBuilder – reads directly from colorService
      body: ListenableBuilder(
        listenable: colorService,
        builder: (context, _) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Q2: renders a row for every ColorType automatically
                for (final entry in colorService.taps.entries)
                  Text(
                    'Number of ColorType.${entry.key.name} = ${entry.value}',
                    style: const TextStyle(fontSize: 18),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
