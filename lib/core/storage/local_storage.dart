import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _onboardingKey = 'is_first_run';

  // checking the onboarding screen is shown
  static Future<bool> isFirstRun() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? true;
  }

  // recording the status of showing onboarding screen
  static Future<void> setOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, false);
  }
}