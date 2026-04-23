import 'package:flutter/material.dart';

class AppColors {
  // Primary: Deep Navy
  static const Color primary = Color(0xFF0F277D);
  static const Color primaryLight = Color(0xFF3F51B5);
  static const Color primaryDark = Color(0xFF081952);

  static const Color secondary = Color(0xFF7485C1); 
  static const Color secondaryContainer = Color(0xFFE8EAF6);

  // Backgrounds: Clean, slightly cool whites to match Navy
  static const Color background = Color(0xFFF4F6FC);
  static const Color cardBg = Colors.white;

  // Text: High contrast for readability
  static const Color textPrimary = Color(0xFF0A0C12); // Near black-blue
  static const Color textSecondary = Color(0xFF535D7A); // Muted navy-grey

  // Accent: Warm gold/amber (Complementary to Navy)
  // Great for Call-to-Action buttons or notifications
  static const Color accent = Color(0xFFFFB039);
  static const Color error = Color(0xFFBA1A1A);
  static const Color success = Color(0xFF2E7D32);
}