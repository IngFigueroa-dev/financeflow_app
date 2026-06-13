import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  // Gradientes Premium
  static LinearGradient getAuthGradient(bool isDark) {
    return LinearGradient(
      colors: isDark
          ? const [
              Color(0xFF0F172A), // Slate 900
              Color(0xFF1E1B4B), // Deep Indigo
            ]
          : const [
              Color(0xFFEEF2F6), // Light Slate
              Color(0xFFE0E7FF), // Soft Indigo
            ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }

  static LinearGradient getBalanceCardGradient(bool isDark) {
    return LinearGradient(
      colors: isDark
          ? const [
              Color(0xFF1E1B4B), // Deep Indigo
              Color(0xFF312E81), // Violeta
              Color(0xFF4F46E5), // Indigo Accent
            ]
          : const [
              Color(0xFF4F46E5), // Indigo Accent
              Color(0xFF6366F1), // Indigo
              Color(0xFF818CF8), // Celeste
            ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  static LinearGradient getDrawerHeaderGradient() {
    return const LinearGradient(
      colors: [
        Color(0xFF1E1B4B), // Deep Indigo
        Color(0xFF312E81), // Violet
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  // Estilos de texto semánticos
  static TextStyle getTitleStyle(bool isDark, {double fontSize = 28}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: AppColors.getTextPrimary(isDark),
      letterSpacing: 0.5,
    );
  }

  static TextStyle getSubtitleStyle(bool isDark, {double fontSize = 14}) {
    return TextStyle(
      fontSize: fontSize,
      color: AppColors.getTextSecondary(isDark),
      height: 1.4,
    );
  }

  static TextStyle getBodyStyle(bool isDark, {double fontSize = 15, bool isBold = false}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      color: AppColors.getTextPrimary(isDark),
    );
  }

  // Decoraciones comunes de tarjetas
  static BoxDecoration getCardDecoration(bool isDark, {double radius = 20}) {
    return BoxDecoration(
      color: AppColors.getCardBg(isDark),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        )
      ],
    );
  }

  // Estilos de Campo de Entrada (TextFormField)
  static InputDecoration getFieldDecoration({
    required String labelText,
    required bool isDark,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    final fillColor = isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03);
    final borderSideColor = isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.08);

    return InputDecoration(
      labelText: labelText,
      labelStyle: TextStyle(color: isDark ? Colors.white.withValues(alpha: 0.6) : Colors.black.withValues(alpha: 0.5)),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: fillColor,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: borderSideColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.getPrimary(isDark), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    );
  }
}
