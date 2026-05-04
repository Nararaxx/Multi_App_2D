import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static TextTheme buildTextTheme() {
    return GoogleFonts.notoSansMyanmarTextTheme(
      TextTheme(
        // h1 -> displayLarge
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // h2 -> displayMedium
        displayMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // h3 -> displaySmall
        displaySmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // h4 -> headlineMedium
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),

        headlineSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),

        // bodyLg -> bodyLarge
        bodyLarge: TextStyle(
          fontSize: 18,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // body (Default) -> bodyMedium
        bodyMedium: TextStyle(
          fontSize: 16,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // bodySm -> bodySmall
        bodySmall: TextStyle(
          fontSize: 14,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
        // bodyXs -> labelSmall (or custom)
        labelSmall: TextStyle(
          fontSize: 12,
          color: AppColors.textPrimary,
          letterSpacing: -0.1,
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        secondary: AppColors.secondary,
        surface: Colors.white,
      ),
      // Typography ကို Design နဲ့ ဆင်အောင် ဝိုင်းတဲ့ Font သုံးသင့်တယ် (e.g. GoogleFonts.poppins)
      textTheme: buildTextTheme(),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: Colors.white,
      ),
      // Button Style
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
