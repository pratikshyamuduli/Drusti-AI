import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers whether the user chose Odia.
class LanguageSettings extends ChangeNotifier {
  LanguageSettings._();

  static final LanguageSettings instance = LanguageSettings._();

  static const _key = 'drusti_language_odia';

  bool _isOdia = false;

  bool get isOdia => _isOdia;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isOdia = prefs.getBool(_key) ?? false;
    } catch (_) {
      _isOdia = false;
    }
  }

  Future<void> setOdia(bool value) async {
    if (_isOdia == value) return;

    _isOdia = value;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_key, value);
    } catch (_) {
      // The choice still works for this session.
    }
  }
}
