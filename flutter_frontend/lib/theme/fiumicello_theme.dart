import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FiumicelloColors {
  // Primary
  static const Color turquoiseTyrrhenian = Color(0xFF008B8B);
  static const Color pineGreen = Color(0xFF2E8B57); 
  
  // Neutrals
  static const Color marbleWhite = Color(0xFFF5F5F5); 
  static const Color pureWhite = Color(0xFFFFFFFF); 
  static const Color pebbleGrey = Color(0xFFA9A9A9); 
  static const Color charcoal = Color(0xFF333333); 
  
  // Feedback
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFFBC02D);
  static const Color success = Color(0xFF388E3C);
}

class FiumicelloTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: FiumicelloColors.marbleWhite,
      colorScheme: ColorScheme.light(
        primary: FiumicelloColors.turquoiseTyrrhenian,
        secondary: FiumicelloColors.pineGreen,
        surface: FiumicelloColors.pureWhite,
        error: FiumicelloColors.error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: FiumicelloColors.charcoal,
      ),
      
      // Typography
      textTheme: TextTheme(
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: FiumicelloColors.charcoal,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: FiumicelloColors.charcoal,
        ),
        bodyLarge: GoogleFonts.lato(
          fontSize: 16,
          color: FiumicelloColors.charcoal,
        ),
        bodyMedium: GoogleFonts.lato(
          fontSize: 14,
          color: FiumicelloColors.charcoal,
        ),
        labelLarge: GoogleFonts.lato(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),

      // Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: FiumicelloColors.pineGreen,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: FiumicelloColors.pureWhite,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
