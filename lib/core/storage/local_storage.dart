import 'dart:convert';

import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static late SharedPreferences _prefs;

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _fcmTokenKey = 'fcm_token';
  static const String _rememberEmailKey = 'remember_email';
  static const String _rememberPasswordKey = 'remember_password';
  static const String _accountsKey = 'saved_accounts';
  static const String _notificationEnabledKey = 'notification_enabled';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveTokens(String access, String refresh) async {
    await _prefs.setString(_accessTokenKey, access);
    await _prefs.setString(_refreshTokenKey, refresh);
  }

  static String? getAccessToken() => _prefs.getString(_accessTokenKey);
  static String? getRefreshToken() => _prefs.getString(_refreshTokenKey);

  static Future<void> clearAuth() async {
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
  }

  static Future<void> saveFCMToken(String token) async {
    await _prefs.setString(_fcmTokenKey, token);
  }

  static String? getFCMToken() => _prefs.getString(_fcmTokenKey);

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

  static Future<void> saveNotificationStatus(bool isEnabled) async {
    await _prefs.setBool(_notificationEnabledKey, isEnabled);
  }

  static bool isNotificationEnabled() => _prefs.getBool(_notificationEnabledKey) ?? true;
}
