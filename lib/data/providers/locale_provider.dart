import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static const String _localeKey = 'app_locale';

  Locale _locale = const Locale('es'); // Default: Spanish

  Locale get locale => _locale;
  bool get isEnglish => _locale.languageCode == 'en';
  bool get isSpanish => _locale.languageCode == 'es';

  LocaleProvider() {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLang = prefs.getString(_localeKey);
      if (savedLang != null) {
        _locale = Locale(savedLang);
        notifyListeners();
      }
    } catch (_) {
      // Use default if loading fails
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.languageCode);
    } catch (_) {}
  }

  Future<void> toggleLocale() async {
    final newLocale = _locale.languageCode == 'es'
        ? const Locale('en')
        : const Locale('es');
    await setLocale(newLocale);
  }
}
