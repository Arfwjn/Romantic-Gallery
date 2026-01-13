import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Romantic color palette
  static const Color creamBase = Color(0xFFFFF8F0);
  static const Color peachPrimary = Color(0xFFFFD4B8);
  static const Color blushPink = Color(0xFFFFB5C2);
  static const Color softCoral = Color(0xFFFF9F9F);
  static const Color pastelBeige = Color(0xFFFFF4E8);
  static const Color deepRose = Color(0xFFE8A0A0);
  static const Color warmGold = Color(0xFFFFD7A8);

  // Gradients
  static const LinearGradient warmGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFF8F0),
      Color(0xFFFFE8D8),
      Color(0xFFFFD4B8),
    ],
  );

  static const LinearGradient romanticGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFB5C2),
      Color(0xFFFFD4B8),
      Color(0xFFFFF8F0),
    ],
  );

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: blushPink,
      scaffoldBackgroundColor: creamBase,
      colorScheme: ColorScheme.light(
        primary: blushPink,
        secondary: peachPrimary,
        surface: pastelBeige,
        background: creamBase,
        error: softCoral,
      ),

      // Text theme with romantic fonts
      textTheme: TextTheme(
        displayLarge: GoogleFonts.dancingScript(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: deepRose,
        ),
        displayMedium: GoogleFonts.dancingScript(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: deepRose,
        ),
        headlineMedium: GoogleFonts.pacifico(
          fontSize: 24,
          color: deepRose,
        ),
        titleLarge: GoogleFonts.quicksand(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: deepRose,
        ),
        titleMedium: GoogleFonts.quicksand(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
        bodyLarge: GoogleFonts.quicksand(
          fontSize: 16,
          color: Colors.black87,
        ),
        bodyMedium: GoogleFonts.quicksand(
          fontSize: 14,
          color: Colors.black54,
        ),
        labelLarge: GoogleFonts.quicksand(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),

      // App bar theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: deepRose),
        titleTextStyle: GoogleFonts.dancingScript(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: deepRose,
        ),
      ),

      // Card theme
      cardTheme: CardTheme(
        elevation: 8,
        shadowColor: blushPink.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        color: Colors.white,
      ),

      // Floating action button theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: blushPink,
        foregroundColor: Colors.white,
        elevation: 8,
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: blushPink, width: 2),
        ),
        labelStyle: GoogleFonts.quicksand(
          color: Colors.black54,
        ),
      ),

      // Icon theme
      iconTheme: const IconThemeData(
        color: deepRose,
      ),
    );
  }
}
