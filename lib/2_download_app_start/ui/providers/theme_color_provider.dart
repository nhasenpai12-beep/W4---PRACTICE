import 'package:flutter/material.dart';

enum ThemeColor {
  blue(color: Color.fromARGB(255, 34, 118, 229)),
  pink(color: Color.fromARGB(255, 229, 158, 221)),
  green(color: Color.fromARGB(255, 156, 202, 8));

  const ThemeColor({required this.color});

  final Color color;
  Color get backgroundColor => color.withAlpha(100);
}

// Global instance – no state drilling needed
final themeColorProvider = ThemeColorProvider();

class ThemeColorProvider extends ChangeNotifier {
  ThemeColor _current = ThemeColor.blue;

  ThemeColor get current => _current;

  void setThemeColor(ThemeColor value) {
    if (_current == value) return;
    _current = value;
    notifyListeners();
  }
}
