import 'package:shared_preferences/shared_preferences.dart';

class SharedprefrerencesManager {
  SharedPreferences? _preferences;

  SharedprefrerencesManager._privateconstructor();

  static final SharedprefrerencesManager _instance =
      SharedprefrerencesManager._privateconstructor();

  factory SharedprefrerencesManager() {
    return _instance;
  }
  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<void> setstring(String key, String value) async {
    await _preferences?.setString(key, value);
  }

  Future<void> setbool(String key, bool value) async {
    await _preferences?.setBool(key, value);
  }

  Future<void> setint(String key, int value) async {
    await _preferences?.setInt(key, value);
  }

  String? getString(String key) {
    return _preferences?.getString(key);
  }

  int? getint(String key) {
    return _preferences?.getInt(key);
  }

  bool? getbool(String key) {
    return _preferences?.getBool(key);
  }

  Future<void> remove(String key) async {
    await _preferences?.remove(key);
  }
}
