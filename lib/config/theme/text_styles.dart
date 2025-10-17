import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// SPAR Typography System
/// Based on modern design principles with Poppins and Inter fonts
class SPARTextStyles {
  SPARTextStyles._();

  // Font family
  static const String primaryFont = 'Poppins';
  static const String secondaryFont = 'Inter';

  // ============================================================================
  // DISPLAY STYLES (Large headlines, hero text)
  // ============================================================================

  /// Display Large - 32px, Bold
  /// Usage: Hero headlines, main page titles
  static TextStyle displayLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      height: 1.2,
      letterSpacing: -0.5,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Display Medium - 28px, Bold
  /// Usage: Section headlines, important titles
  static TextStyle displayMedium(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      height: 1.2,
      letterSpacing: -0.5,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Display Small - 24px, SemiBold
  /// Usage: Card titles, modal titles
  static TextStyle displaySmall(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      height: 1.3,
      letterSpacing: -0.25,
      color: color ?? SPARColors.darkGrey,
    );
  }

  // ============================================================================
  // HEADLINE STYLES (Section headers)
  // ============================================================================

  /// Headline Large - 22px, SemiBold
  /// Usage: Screen titles, section headers
  static TextStyle headlineLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Headline Medium - 20px, SemiBold
  /// Usage: AppBar titles, card headers
  static TextStyle headlineMedium(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: color ?? SPARColors.darkGrey,
    );
  }

  // ============================================================================
  // TITLE STYLES (Subsections, product names)
  // ============================================================================

  /// Title Large - 18px, SemiBold
  /// Usage: Product names, card titles
  static TextStyle titleLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.4,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Title Medium - 16px, Medium
  /// Usage: List item titles, button text
  static TextStyle titleMedium(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Title Small - 14px, Medium
  /// Usage: Small titles, menu items
  static TextStyle titleSmall(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: color ?? SPARColors.darkGrey,
    );
  }

  // ============================================================================
  // BODY STYLES (Content text)
  // ============================================================================

  /// Body Large - 16px, Regular
  /// Usage: Main content, descriptions
  static TextStyle bodyLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Body Medium - 14px, Regular
  /// Usage: Body text, product descriptions
  static TextStyle bodyMedium(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color ?? SPARColors.darkGrey,
    );
  }

  /// Body Small - 12px, Regular
  /// Usage: Helper text, metadata
  static TextStyle bodySmall(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  // ============================================================================
  // LABEL STYLES (UI labels, badges)
  // ============================================================================

  /// Label Large - 14px, Medium
  /// Usage: Input labels, form labels
  static TextStyle labelLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  /// Label Medium - 12px, Medium
  /// Usage: Badges, tags, chip labels
  static TextStyle labelMedium(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  /// Label Small - 11px, Medium
  /// Usage: Small badges, micro labels
  static TextStyle labelSmall(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      height: 1.4,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  // ============================================================================
  // SPECIALIZED STYLES
  // ============================================================================

  /// Button Text - 16px, SemiBold
  /// Usage: Button labels
  static TextStyle buttonText(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.2,
      letterSpacing: 0.5,
      color: color ?? SPARColors.white,
    );
  }

  /// Button Text Small - 14px, SemiBold
  /// Usage: Small button labels
  static TextStyle buttonTextSmall(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.2,
      letterSpacing: 0.5,
      color: color ?? SPARColors.white,
    );
  }

  /// Price Text - 18px, Bold
  /// Usage: Product prices
  static TextStyle priceText(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      height: 1.2,
      color: color ?? SPARColors.sparGreen,
    );
  }

  /// Price Text Large - 24px, Bold
  /// Usage: Large price displays
  static TextStyle priceTextLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      height: 1.2,
      color: color ?? SPARColors.sparGreen,
    );
  }

  /// Original Price Text - 14px, Regular, Strikethrough
  /// Usage: Original prices (before discount)
  static TextStyle originalPriceText(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.2,
      decoration: TextDecoration.lineThrough,
      decorationColor: SPARColors.mediumGrey,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  /// Discount Badge Text - 12px, Bold
  /// Usage: Discount percentages
  static TextStyle discountBadgeText(BuildContext context) {
    return GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      height: 1.2,
      color: SPARColors.white,
    );
  }

  /// Points Text - 14px, Bold
  /// Usage: Loyalty points display
  static TextStyle pointsText(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      height: 1.2,
      color: color ?? SPARColors.sparYellow,
    );
  }

  /// Points Text Large - 48px, Bold
  /// Usage: Large points displays
  static TextStyle pointsTextLarge(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 48,
      fontWeight: FontWeight.bold,
      height: 1.1,
      color: color ?? SPARColors.white,
    );
  }

  /// Caption Text - 12px, Regular
  /// Usage: Captions, timestamps, metadata
  static TextStyle caption(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: color ?? SPARColors.mediumGrey,
    );
  }

  /// Overline Text - 10px, Medium, Uppercase
  /// Usage: Category labels, section labels
  static TextStyle overline(BuildContext context, {Color? color}) {
    return GoogleFonts.inter(
      fontSize: 10,
      fontWeight: FontWeight.w500,
      height: 1.4,
      letterSpacing: 1.5,
      color: color ?? SPARColors.mediumGrey,
    ).copyWith(
      fontFeatures: [const FontFeature.enable('smcp')],
    );
  }

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Apply color to any TextStyle
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  /// Make text bold
  static TextStyle bold(TextStyle style) {
    return style.copyWith(fontWeight: FontWeight.bold);
  }

  /// Make text italic
  static TextStyle italic(TextStyle style) {
    return style.copyWith(fontStyle: FontStyle.italic);
  }

  /// Add underline
  static TextStyle underline(TextStyle style) {
    return style.copyWith(decoration: TextDecoration.underline);
  }

  /// Add strikethrough
  static TextStyle strikethrough(TextStyle style) {
    return style.copyWith(decoration: TextDecoration.lineThrough);
  }

  // ============================================================================
  // THEME DATA HELPERS
  // ============================================================================

  /// Get complete text theme for Material theme
  static TextTheme getTextTheme(BuildContext context) {
    return TextTheme(
      displayLarge: displayLarge(context),
      displayMedium: displayMedium(context),
      displaySmall: displaySmall(context),
      headlineLarge: headlineLarge(context),
      headlineMedium: headlineMedium(context),
      titleLarge: titleLarge(context),
      titleMedium: titleMedium(context),
      titleSmall: titleSmall(context),
      bodyLarge: bodyLarge(context),
      bodyMedium: bodyMedium(context),
      bodySmall: bodySmall(context),
      labelLarge: labelLarge(context),
      labelMedium: labelMedium(context),
      labelSmall: labelSmall(context),
    );
  }

  /// Get dark theme text theme
  static TextTheme getDarkTextTheme(BuildContext context) {
    return TextTheme(
      displayLarge: displayLarge(context, color: SPARColors.white),
      displayMedium: displayMedium(context, color: SPARColors.white),
      displaySmall: displaySmall(context, color: SPARColors.white),
      headlineLarge: headlineLarge(context, color: SPARColors.white),
      headlineMedium: headlineMedium(context, color: SPARColors.white),
      titleLarge: titleLarge(context, color: SPARColors.white),
      titleMedium: titleMedium(context, color: SPARColors.white),
      titleSmall: titleSmall(context, color: SPARColors.white),
      bodyLarge: bodyLarge(context, color: SPARColors.darkTextPrimary),
      bodyMedium: bodyMedium(context, color: SPARColors.darkTextPrimary),
      bodySmall: bodySmall(context, color: SPARColors.darkTextSecondary),
      labelLarge: labelLarge(context, color: SPARColors.darkTextSecondary),
      labelMedium: labelMedium(context, color: SPARColors.darkTextSecondary),
      labelSmall: labelSmall(context, color: SPARColors.darkTextSecondary),
    );
  }
}

