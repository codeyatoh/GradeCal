import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color background = Colors.white;
  static const Color foreground = Color(0xFF020817); // 222.2 47.4% 11.2%
  static const Color muted = Color(0xFFF1F5F9); // 210 40% 96.1%
  static const Color mutedForeground = Color(0xFF64748B); // 215.4 16.3% 46.9%
  static const Color border = Color(0xFFE2E8F0); // 214.3 31.8% 91.4%
  static const Color input = Color(0xFFE2E8F0);
  static const Color primary = Color(0xFF020817);
  static const Color primaryForeground = Color(0xFFF8FAFC); // 210 40% 98%
  static const Color secondary = Color(0xFFF1F5F9);
  static const Color secondaryForeground = Color(
    0xFF0F172A,
  ); // 222.2 47.4% 11.2%

  // Text Styles
  static TextStyle get pacifico => GoogleFonts.pacifico();
  static TextStyle get poppins => GoogleFonts.poppins();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: primary,
        onPrimary: primaryForeground,
        secondary: secondary,
        onSecondary: secondaryForeground,
        surface: background,
        onSurface: foreground,
        outline: border,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().apply(
        bodyColor: foreground,
        displayColor: foreground,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF9FAFB), // gray-50
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), // rounded-xl
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
      ),
    );
  }
}
