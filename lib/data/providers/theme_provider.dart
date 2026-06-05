import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true; // Por defecto inicia en Modo Oscuro

  bool get isDarkMode => _isDarkMode;

  // Alternar entre temas
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
