import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/colors.dart';
import 'theme/shadows.dart';

class AppTheme {
  // SPAR Brand Colors - Official color palette
  static const Color primaryColor = SPARColors.sparGreen;
  static const Color secondaryColor = SPARColors.sparRed;
  static const Color accentColor = SPARColors.sparYellow;
  static const Color successColor = SPARColors.success;
  static const Color warningColor = SPARColors.warning;
  static const Color errorColor = SPARColors.error;

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: Colors.white,
      error: errorColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Color(0xFF1E1E1E),
    ),
    scaffoldBackgroundColor: SPARColors.backgroundGrey,
    appBarTheme: AppBarTheme(
      backgroundColor: SPARColors.white,
      elevation: 0,
      shadowColor: SPARColors.shadowLight,
      iconTheme: const IconThemeData(color: SPARColors.darkGrey),
      titleTextStyle: GoogleFonts.poppins(
        color: SPARColors.darkGrey,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      const TextTheme(
        displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: SPARColors.darkGrey),
        displayMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: SPARColors.darkGrey),
        displaySmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: SPARColors.darkGrey),
        headlineMedium: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: SPARColors.darkGrey),
        titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: SPARColors.darkGrey),
        titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: SPARColors.darkGrey),
        bodyLarge: TextStyle(fontSize: 16, color: SPARColors.darkGrey),
        bodyMedium: TextStyle(fontSize: 14, color: SPARColors.darkGrey),
        bodySmall: TextStyle(fontSize: 12, color: SPARColors.mediumGrey),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shadowColor: SPARColors.shadowLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: SPARColors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: SPARColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SPARColors.lightGrey, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SPARColors.lightGrey, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SPARColors.error, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: SPARColors.white,
      elevation: 8,
      selectedItemColor: primaryColor,
      unselectedItemColor: SPARColors.mediumGrey,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      unselectedLabelStyle:
          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: SPARColors.darkPrimary,
    colorScheme: const ColorScheme.dark(
      primary: SPARColors.darkPrimary,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: SPARColors.darkSurface,
      error: errorColor,
      onPrimary: SPARColors.darkBackground,
      onSecondary: SPARColors.white,
      onSurface: SPARColors.darkTextPrimary,
    ),
    scaffoldBackgroundColor: SPARColors.darkBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: SPARColors.darkSurface,
      elevation: 0,
      shadowColor: SPARColors.shadowMedium,
      iconTheme: const IconThemeData(color: SPARColors.white),
      titleTextStyle: GoogleFonts.poppins(
        color: SPARColors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    textTheme: GoogleFonts.poppinsTextTheme(
      const TextTheme(
        displayLarge: TextStyle(
            fontSize: 32, fontWeight: FontWeight.bold, color: SPARColors.white),
        displayMedium: TextStyle(
            fontSize: 28, fontWeight: FontWeight.bold, color: SPARColors.white),
        displaySmall: TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold, color: SPARColors.white),
        headlineMedium: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w600, color: SPARColors.white),
        titleLarge: TextStyle(
            fontSize: 18, fontWeight: FontWeight.w600, color: SPARColors.white),
        titleMedium: TextStyle(
            fontSize: 16, fontWeight: FontWeight.w500, color: SPARColors.white),
        bodyLarge: TextStyle(fontSize: 16, color: SPARColors.darkTextPrimary),
        bodyMedium: TextStyle(fontSize: 14, color: SPARColors.darkTextPrimary),
        bodySmall: TextStyle(fontSize: 12, color: SPARColors.darkTextSecondary),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shadowColor: SPARColors.shadowHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: SPARColors.darkSurface,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: SPARColors.darkPrimary,
        foregroundColor: SPARColors.white,
        elevation: 0,
        shadowColor: SPARColors.shadowGreen,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(0, 56),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: SPARColors.darkPrimary,
        side: const BorderSide(color: SPARColors.darkPrimary, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(0, 56),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: SPARColors.darkSurfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: SPARColors.darkTextDisabled, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: SPARColors.darkTextDisabled, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SPARColors.darkPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: SPARColors.error, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: SPARColors.darkSurface,
      elevation: 8,
      selectedItemColor: SPARColors.darkPrimary,
      unselectedItemColor: SPARColors.mediumGrey,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      unselectedLabelStyle:
          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
  );
}
