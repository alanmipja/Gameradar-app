import 'package:flutter/material.dart';

abstract final class AppColors {
  static const navy = Color(0xFF111B2E);
  static const navySoft = Color(0xFF1E2B45);
  static const cyan = Color(0xFF32D6C6);
  static const cyanDark = Color(0xFF087F8C);
  static const cyanTint = Color(0xFFE0F8F5);
  static const danger = Color(0xFFC0392B);
  static const warning = Color(0xFF8A6500);
  static const page = Color(0xFFF4F6FA);
  static const border = Color(0xFFE3E8F0);
  static const text = Color(0xFF172033);
  static const muted = Color(0xFF6D7687);
  static const placeholder = Color(0xFFA3ACBA);
}

abstract final class AppTheme {
  static ThemeData get light {
    return ThemeData(
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: AppColors.cyan,
            brightness: Brightness.light,
            surface: AppColors.page,
          ).copyWith(
            primary: AppColors.cyan,
            onPrimary: AppColors.navy,
            secondary: AppColors.navySoft,
            onSecondary: Colors.white,
            onSurface: AppColors.text,
          ),
      scaffoldBackgroundColor: AppColors.page,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.cyanDark, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.cyan,
          foregroundColor: AppColors.navy,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      useMaterial3: true,
    );
  }
}
