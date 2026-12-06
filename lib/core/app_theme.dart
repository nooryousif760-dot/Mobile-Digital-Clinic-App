import 'package:flutter/material.dart';

abstract final class ClinicColors {
  static const brand = Color(0xFF087F72);
  static const brandDark = Color(0xFF075E56);
  static const mist = Color(0xFFF4F8F7);
  static const ink = Color(0xFF17252D);
  static const muted = Color(0xFF64748B);
  static const border = Color(0xFFDCE7E5);
  static const successSoft = Color(0xFFDDF7F1);
  static const warningSoft = Color(0xFFFFF5D6);
  static const danger = Color(0xFFDC3F56);
  static const dangerSoft = Color(0xFFFFEAED);
}

abstract final class ClinicTheme {
  static ThemeData build({required bool isArabic}) {
    final fontFamily = isArabic ? 'Noto Kufi Arabic' : 'Inter';
    final base = ThemeData.light().textTheme.apply(fontFamily: fontFamily);
    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: ClinicColors.mist,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ClinicColors.brand,
        primary: ClinicColors.brand,
        surface: Colors.white,
        error: ClinicColors.danger,
      ),
      textTheme: base.apply(
        bodyColor: ClinicColors.ink,
        displayColor: ClinicColors.ink,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ClinicColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ClinicColors.brand, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ClinicColors.danger),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 54),
          backgroundColor: ClinicColors.brand,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 54),
          foregroundColor: ClinicColors.brand,
          side: const BorderSide(color: Color(0xFFA7D9D2)),
          backgroundColor: const Color(0xFFEDF9F7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFE0EAE8)),
        ),
      ),
    );
  }
}
