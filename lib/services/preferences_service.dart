import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  late SharedPreferencesAsync _pref;

  PreferencesService._internal();

  static final PreferencesService instance = PreferencesService._internal();

  void init() {
    _pref = SharedPreferencesAsync();
  }

  Future<void> setBool(String key, bool value) async {
    await _pref.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return await _pref.getBool(key);
  }
}
