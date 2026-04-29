import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static const String _onboardingKey = 'is_first_run';
  static const String _tokenKey = 'jwt_token';
  static const String _searchHistoryKey = 'search_history';

  // intialization function to call from main.dart
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveSearchKeyword(String keyword) async {
    List<String> history = getSearchHistory();
    history.remove(keyword);
    history.insert(0, keyword);
    if (history.length > 20) history = history.sublist(0, 20);
    await _prefs.setStringList(_searchHistoryKey, history);
  }

  static List<String> getSearchHistory() {
    return _prefs.getStringList(_searchHistoryKey) ?? [];
  }

  static Future<void> clearSearchHistory() async {
    await _prefs.remove(_searchHistoryKey);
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
