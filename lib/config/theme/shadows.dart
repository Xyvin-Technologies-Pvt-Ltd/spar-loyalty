import 'package:flutter/material.dart';
import 'colors.dart';

/// SPAR Shadow System
/// Provides consistent elevation and shadow styles
class SPARShadows {
  SPARShadows._();

  // ============================================================================
  // ELEVATION SHADOWS
  // ============================================================================

  /// Shadow Level 1 - Subtle elevation
  /// Usage: Hover states, subtle elevation
  static List<BoxShadow> get shadow1 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.04),
          offset: const Offset(0, 1),
          blurRadius: 2,
          spreadRadius: 0,
        ),
      ];

  /// Shadow Level 2 - Low elevation
  /// Usage: Cards, buttons
  static List<BoxShadow> get shadow2 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.08),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// Shadow Level 3 - Medium elevation
  /// Usage: Floating elements, dropdowns
  static List<BoxShadow> get shadow3 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.12),
          offset: const Offset(0, 4),
          blurRadius: 16,
          spreadRadius: 0,
        ),
      ];

  /// Shadow Level 4 - High elevation
  /// Usage: Modals, dialogs, bottom sheets
  static List<BoxShadow> get shadow4 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.16),
          offset: const Offset(0, 8),
          blurRadius: 24,
          spreadRadius: 0,
        ),
      ];

  /// Shadow Level 5 - Maximum elevation
  /// Usage: Full-screen modals, overlays
  static List<BoxShadow> get shadow5 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.20),
          offset: const Offset(0, 12),
          blurRadius: 32,
          spreadRadius: 0,
        ),
      ];

  // ============================================================================
  // COLORED SHADOWS (for brand elements)
  // ============================================================================

  /// Green shadow - For primary buttons and green elements
  static List<BoxShadow> get greenShadow => [
        BoxShadow(
          color: SPARColors.sparGreen.withOpacity(0.30),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  /// Red shadow - For offer cards and discount badges
  static List<BoxShadow> get redShadow => [
        BoxShadow(
          color: SPARColors.sparRed.withOpacity(0.30),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  /// Yellow shadow - For loyalty cards and premium elements
  static List<BoxShadow> get yellowShadow => [
        BoxShadow(
          color: SPARColors.sparYellow.withOpacity(0.30),
          offset: const Offset(0, 4),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  // ============================================================================
  // INNER SHADOWS (for inset effects)
  // ============================================================================

  /// Inner shadow - For input fields and inset elements
  static List<BoxShadow> get innerShadow => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.04),
          offset: const Offset(0, 2),
          blurRadius: 4,
          spreadRadius: -2,
        ),
      ];

  // ============================================================================
  // SPECIALIZED SHADOWS
  // ============================================================================

  /// Card shadow - For product cards and content cards
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.06),
          offset: const Offset(0, 2),
          blurRadius: 12,
          spreadRadius: 0,
        ),
      ];

  /// Button shadow - For elevated buttons
  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.10),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// Bottom navigation shadow - For bottom app bar
  static List<BoxShadow> get bottomNavShadow => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.08),
          offset: const Offset(0, -2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  /// App bar shadow - For top app bar
  static List<BoxShadow> get appBarShadow => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.04),
          offset: const Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
      ];

  // ============================================================================
  // DARK MODE SHADOWS
  // ============================================================================

  /// Shadow for dark mode - Lighter shadows
  static List<BoxShadow> get darkShadow1 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.2),
          offset: const Offset(0, 1),
          blurRadius: 2,
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get darkShadow2 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.3),
          offset: const Offset(0, 2),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get darkShadow3 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.4),
          offset: const Offset(0, 4),
          blurRadius: 16,
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get darkShadow4 => [
        BoxShadow(
          color: SPARColors.black.withOpacity(0.5),
          offset: const Offset(0, 8),
          blurRadius: 24,
          spreadRadius: 0,
        ),
      ];

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Get shadow by elevation level (1-5)
  static List<BoxShadow> getShadowByLevel(int level) {
    switch (level) {
      case 1:
        return shadow1;
      case 2:
        return shadow2;
      case 3:
        return shadow3;
      case 4:
        return shadow4;
      case 5:
        return shadow5;
      default:
        return shadow2;
    }
  }

  /// Get dark mode shadow by elevation level (1-4)
  static List<BoxShadow> getDarkShadowByLevel(int level) {
    switch (level) {
      case 1:
        return darkShadow1;
      case 2:
        return darkShadow2;
      case 3:
        return darkShadow3;
      case 4:
        return darkShadow4;
      default:
        return darkShadow2;
    }
  }

  /// Create custom shadow with specific parameters
  static List<BoxShadow> customShadow({
    required Color color,
    required Offset offset,
    required double blur,
    double spread = 0,
  }) {
    return [
      BoxShadow(
        color: color,
        offset: offset,
        blurRadius: blur,
        spreadRadius: spread,
      ),
    ];
  }
}

