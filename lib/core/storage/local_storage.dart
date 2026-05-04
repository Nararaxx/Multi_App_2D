import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static const String _tokenKey = 'jwt_token';
  static const String _rememberEmailKey = 'remember_email';
  static const String _rememberPasswordKey = 'remember_password';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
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

  // remember email and password
  static Future<void> saveCredentials(String email, String password) async {
    await _prefs.setString(_rememberEmailKey, email);
    await _prefs.setString(_rememberPasswordKey, password);
  }

  static Map<String, String?> getCredentials() {
    return {
      'email': _prefs.getString(_rememberEmailKey),
      'password': _prefs.getString(_rememberPasswordKey),
    };
  }

  static Future<void> clearCredentials() async {
    await _prefs.remove(_rememberEmailKey);
    await _prefs.remove(_rememberPasswordKey);
  }
}
