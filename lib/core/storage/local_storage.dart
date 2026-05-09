import 'dart:convert';

import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static const String _tokenKey = 'jwt_token';
  static const String _rememberEmailKey = 'remember_email';
  static const String _rememberPasswordKey = 'remember_password';
  static const String _accountsKey = 'saved_accounts';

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

  static Future<void> addAccount(SavedAccount account) async {
    final List<SavedAccount> currentAccounts = getAccounts();
    currentAccounts.add(account);
    await saveAccounts(currentAccounts);
  }

  static Future<void> saveAccounts(List<SavedAccount> accounts) async {
    final String encodedData = jsonEncode(accounts.map((e) => e.toJson()).toList());
    await _prefs.setString(_accountsKey, encodedData);
  }

  static List<SavedAccount> getAccounts() {
    final String? accountsData = _prefs.getString(_accountsKey);
    if (accountsData == null || accountsData.isEmpty) return [];
    
    try {
      final List<dynamic> decoded = jsonDecode(accountsData);
      return decoded.map((item) => SavedAccount.fromJson(item)).toList();
    } catch (e) {
      return [];
    }
  }
}
