import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the language chosen inside the app. Null means "follow the phone".
class LocaleController extends ChangeNotifier {
  LocaleController._(this._prefs, this._locale);

  static const _key = 'language';
  final SharedPreferences _prefs;
  Locale? _locale;

  Locale? get locale => _locale;

  static Future<LocaleController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key);
    return LocaleController._(prefs, code == null ? null : Locale(code));
  }

  Future<void> setLanguage(String code) async {
    _locale = Locale(code);
    notifyListeners();
    await _prefs.setString(_key, code);
  }
}
