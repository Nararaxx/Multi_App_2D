import 'package:flutter/material.dart';

class AppColors {
  // Primary: Deep Navy
  static const Color primary = Color(0xFF0B2D72);
  static const Color primaryLight = Color(0xFF0AC4E0);
  static const Color primaryDark = Color(0xFF0B2D72);

  static const Color secondary = Color(0xFF7485C1); 
  static const Color secondaryContainer = Color(0xFFE8EAF6);

  // Backgrounds: Clean, slightly cool whites to match Navy
  static const Color background = Color.fromARGB(255, 243, 244, 245);
  static const Color cardBg = Colors.white;

  // Text: High contrast for readability
  static const Color textPrimary = Color(0xFF0A0C12); // Near black-blue
  static const Color textSecondary = Color(0xFF535D7A); // Muted navy-grey

  // Accent: Warm gold/amber (Complementary to Navy)
  // Great for Call-to-Action buttons or notifications
  static const Color accent = Color(0xFFFFB039);
  static const Color error = Color.fromARGB(255, 219, 9, 9);
  static const Color success = Color.fromARGB(255, 13, 163, 20);
}