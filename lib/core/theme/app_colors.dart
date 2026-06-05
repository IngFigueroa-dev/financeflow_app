import 'package:flutter/material.dart';

class AppColors {
  // Colores del Modo Oscuro
  static const Color darkScaffoldBg = Color(0xFF0F172A); // Slate 900
  static const Color darkCardBg = Color(0xFF1E293B); // Slate 800
  static const Color darkPrimary = Color(0xFF6366F1); // Indigo
  static const Color darkSecondary = Color(0xFF818CF8); // Light Indigo
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Colors.white60;

  // Colores del Modo Claro
  static const Color lightScaffoldBg = Color(0xFFF8FAFC); // Slate 50
  static const Color lightCardBg = Colors.white;
  static const Color lightPrimary = Color(0xFF4F46E5); // Indigo oscuro
  static const Color lightSecondary = Color(0xFF6366F1);
  static const Color lightTextPrimary = Color(0xFF1E293B); // Slate 800
  static const Color lightTextSecondary = Colors.black54;

  // Colores compartidos y semánticos
  static const Color income = Colors.greenAccent;
  static const Color expense = Colors.redAccent;
  
  // Métodos dinámicos para simplificar el uso de colores en widgets
  static Color getScaffoldBg(bool isDark) => isDark ? darkScaffoldBg : lightScaffoldBg;
  static Color getCardBg(bool isDark) => isDark ? darkCardBg : lightCardBg;
  static Color getPrimary(bool isDark) => isDark ? darkPrimary : lightPrimary;
  static Color getSecondary(bool isDark) => isDark ? darkSecondary : lightSecondary;
  static Color getTextPrimary(bool isDark) => isDark ? darkTextPrimary : lightTextPrimary;
  static Color getTextSecondary(bool isDark) => isDark ? darkTextSecondary : lightTextSecondary;
}
