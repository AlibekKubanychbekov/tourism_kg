import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  SharedPref({required SharedPreferences prefs}) : _prefs = prefs;
  final SharedPreferences _prefs;

  Future<bool> getBool(String key) async {
    return _prefs.getBool(key) ?? false;
  }

  Future<void> setBool({required String key, required bool value}) async {
    await _prefs.setBool(key, value);
  }
}
