import 'package:flutter/material.dart';
import 'package:tourism_kg/core/settings/storage.dart'; // Укажите правильный путь

class ThemeProvider extends ChangeNotifier {
  ThemeProvider({required SharedPref sharedPref}) : _sharedPref = sharedPref {
    getTheme();
  }

  final SharedPref _sharedPref;
  bool _isDark = false;
  bool get isDark => _isDark;

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    await _sharedPref.setBool(key: 'mode', value: _isDark);
    notifyListeners();
  }

  Future<void> getTheme() async {
    _isDark = await _sharedPref.getBool('mode');
    notifyListeners();
  }
}
