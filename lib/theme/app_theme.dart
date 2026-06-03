import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF081323);
  static const Color primaryLight = Color(0xFF0D2A4C);
  static const Color primaryDark = Color(0xFF04121F);
  static const Color secondary = Color(0xFF0B3A52);
  static const Color secondaryLight = Color(0xFF14607B);

  static const Color accent = Color(0xFF50E6C2);
  static const Color accentSoft = Color(0xFF7CF6DE);
  static const Color accentGlow = Color(0xFF62F0D2);
  static const Color neon = Color(0xFF7EFAE9);

  static const Color background = Color(0xFF050D18);
  static const Color surface = Color(0xFF0D1F32);
  static const Color surfaceVariant = Color(0xFF12263B);
  static const Color primarySurface = Color(0xFF112936);
  static const Color secondarySurface = Color(0xFF18334A);
  static const Color border = Color(0xFF21415C);
  static const Color borderLight = Color(0xFF1B3350);
  static const Color errorSurface = Color(0xFF4F1F24);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF8BD8D8);
  static const Color textHint = Color(0xFF6F8C9D);

  static const Color success = Color(0xFF4EE0B2);
  static const Color warning = Color(0xFFF8C63A);
  static const Color error = Color(0xFFEF6A77);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.textHint,
        type: BottomNavigationBarType.fixed,
        elevation: 12,
        selectedLabelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.accent,
        unselectedLabelColor: AppColors.textHint,
        indicatorColor: AppColors.accent,
        labelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.surfaceVariant,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
          side: BorderSide(color: AppColors.borderLight, width: 0.6),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700),
        displayMedium:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w700),
        headlineLarge:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        headlineMedium:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        headlineSmall:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        titleLarge:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        titleMedium:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        titleSmall:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        bodyLarge:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
        bodyMedium:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
        bodySmall:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
        labelLarge:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        labelMedium:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        labelSmall:
            TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
      ),
    );
  }
}
