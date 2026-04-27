import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static const String _onboardingKey = 'is_first_run';
  static const String _tokenKey = 'jwt_token';

  // intialization function to call from main.dart
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool isFirstRun() {
    return _prefs.getBool(_onboardingKey) ?? true;
  }

  static Future<void> setOnboardingComplete() async {
    await _prefs.setBool(_onboardingKey, false);
  }

  static Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  static String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  static Future<void> clearAuth() async {
    await _prefs.remove(_tokenKey);
  }
}