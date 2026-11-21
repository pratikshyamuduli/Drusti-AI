import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Small app-wide settings: theme mode and "intro already seen".
class AppSettings extends ChangeNotifier {
  AppSettings._();

  static final AppSettings instance = AppSettings._();

  static const _themeKey = 'drusti_theme_mode';
  static const _introKey = 'drusti_intro_seen';

  SharedPreferences? _prefs;
  ThemeMode _themeMode = ThemeMode.system;
  bool _introSeen = false;

  ThemeMode get themeMode => _themeMode;
  bool get introSeen => _introSeen;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _prefs = prefs;

      final stored = prefs.getString(_themeKey);
      _themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.name == stored,
        orElse: () => ThemeMode.system,
      );
      _introSeen = prefs.getBool(_introKey) ?? false;
    } catch (_) {
      // Fall back to defaults if storage is unavailable.
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;

    _themeMode = mode;
    notifyListeners();

    try {
      await _prefs?.setString(_themeKey, mode.name);
    } catch (_) {}
  }

  Future<void> markIntroSeen() async {
    _introSeen = true;

    try {
      await _prefs?.setBool(_introKey, true);
    } catch (_) {}
  }
}
