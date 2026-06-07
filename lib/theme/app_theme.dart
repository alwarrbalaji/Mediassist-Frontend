import 'package:flutter/material.dart';

class AppTheme {
  // ── Core palette from reference image ──
  static const Color darkBg       = Color(0xFF0D1F1A); // deep dark green-black
  static const Color cardDark     = Color(0xFF152820); // card surface dark
  static const Color accent       = Color(0xFF4AE54A); // bright neon green
  static const Color accentSoft   = Color(0xFFB8F5B8); // light mint
  static const Color accentPale   = Color(0xFFE8FBE8); // pale mint fill
  static const Color lavender     = Color(0xFFD4D0FF); // soft lavender (medication cards)
  static const Color white        = Color(0xFFFFFFFF);
  static const Color offWhite     = Color(0xFFF5F5F5);
  static const Color textPrimary  = Color(0xFFFFFFFF);
  static const Color textSecond   = Color(0xFF9BB0A8);
  static const Color textDark     = Color(0xFF1A2E28);
  static const Color cardLight    = Color(0xFF1E3530);
  static const Color urgHigh      = Color(0xFFFF5252);
  static const Color urgMedium    = Color(0xFFFFB300);
  static const Color urgLow       = Color(0xFF4AE54A);

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      colorScheme: ColorScheme.dark(
        primary: accent,
        onPrimary: textDark,
        secondary: accentSoft,
        surface: cardDark,
        onSurface: white,
      ),
      fontFamily: 'Poppins',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: white,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: white,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: white),
        headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: white),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: white),
        titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: white),
        bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: white),
        bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: Color(0xFF9BB0A8)),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF0D1F1A)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: textDark,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600),
          minimumSize: const Size(double.infinity, 54),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardLight,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: accent, width: 1.5),
        ),
        hintStyle: const TextStyle(color: Color(0xFF9BB0A8), fontSize: 14),
        labelStyle: const TextStyle(color: Color(0xFF9BB0A8), fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      ),
    );
  }
}
