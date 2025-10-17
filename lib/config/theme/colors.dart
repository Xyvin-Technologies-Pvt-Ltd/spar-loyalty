import 'package:flutter/material.dart';

/// SPAR Brand Colors - Official color palette
/// Based on SPAR retail brand guidelines
class SPARColors {
  // Private constructor to prevent instantiation
  SPARColors._();

  // ============================================================================
  // PRIMARY BRAND COLORS
  // ============================================================================

  /// SPAR Green - Primary brand color
  /// Usage: Primary buttons, CTAs, active states, links, success messages
  static const Color sparGreen = Color(0xFF00A651);

  /// SPAR Red - Secondary accent color
  /// Usage: Discounts, offers, urgent CTAs, error messages, sale badges
  static const Color sparRed = Color(0xFFE31E24);

  /// SPAR Yellow - Tertiary accent color
  /// Usage: Loyalty badges, premium features, highlights, star ratings
  static const Color sparYellow = Color(0xFFFDB913);

  /// White - Base color
  /// Usage: Backgrounds, cards, text on dark surfaces
  static const Color white = Color(0xFFFFFFFF);

  /// Black - Base color
  /// Usage: Text, icons
  static const Color black = Color(0xFF000000);

  // ============================================================================
  // SUPPORTING COLORS
  // ============================================================================

  /// Dark Green - Darker shade for depth
  /// Usage: Button hover states, dark mode primary, active elements
  static const Color sparDarkGreen = Color(0xFF007A3D);

  /// Light Green - Light tint for backgrounds
  /// Usage: Hover backgrounds, selected backgrounds, subtle accents
  static const Color sparLightGreen = Color(0xFFE6F7EE);

  // ============================================================================
  // NEUTRAL COLORS
  // ============================================================================

  /// Dark Grey - Primary text color
  /// Usage: Headings, body copy, primary text
  static const Color darkGrey = Color(0xFF333333);

  /// Medium Grey - Secondary text color
  /// Usage: Descriptions, helper text, placeholders
  static const Color mediumGrey = Color(0xFF666666);

  /// Light Grey - Borders and dividers
  /// Usage: Borders, dividers, input borders, card outlines
  static const Color lightGrey = Color(0xFFE0E0E0);

  /// Background Grey - Surface color
  /// Usage: App background, card backgrounds, section backgrounds
  static const Color backgroundGrey = Color(0xFFF5F5F5);

  // ============================================================================
  // SEMANTIC COLORS
  // ============================================================================

  /// Success color (uses SPAR Green)
  /// Usage: Success messages, confirmations, stock available
  static const Color success = sparGreen;

  /// Error color (uses SPAR Red)
  /// Usage: Error messages, validation errors, out of stock
  static const Color error = sparRed;

  /// Warning color (uses SPAR Yellow)
  /// Usage: Warning messages, low stock alerts, important notices
  static const Color warning = sparYellow;

  /// Info color (Blue)
  /// Usage: Informational messages, tips, info badges
  static const Color info = Color(0xFF2196F3);

  // ============================================================================
  // DARK MODE COLORS
  // ============================================================================

  /// Dark mode primary background
  static const Color darkBackground = Color(0xFF121212);

  /// Dark mode surface (cards, elevated elements)
  static const Color darkSurface = Color(0xFF1E1E1E);

  /// Dark mode surface variant (hover states)
  static const Color darkSurfaceVariant = Color(0xFF2C2C2C);

  /// Dark mode primary color (lighter green for visibility)
  static const Color darkPrimary = Color(0xFF4CAF50);

  /// Dark mode text colors
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
  static const Color darkTextDisabled = Color(0xFF666666);

  // ============================================================================
  // GRADIENTS
  // ============================================================================

  /// SPAR Green gradient (primary)
  static const LinearGradient greenGradient = LinearGradient(
    colors: [sparGreen, sparDarkGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Red gradient (offers/discounts)
  static const LinearGradient redGradient = LinearGradient(
    colors: [Color(0xFFE31E24), Color(0xFFB71C1C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Yellow gradient (loyalty/premium)
  static const LinearGradient yellowGradient = LinearGradient(
    colors: [sparYellow, Color(0xFFFFD54F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Loyalty Tier Gradients
  /// Silver tier gradient
  static const LinearGradient silverGradient = LinearGradient(
    colors: [Color(0xFF9E9E9E), Color(0xFFBDBDBD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Gold tier gradient
  static const LinearGradient goldGradient = LinearGradient(
    colors: [sparYellow, Color(0xFFFFD54F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Platinum tier gradient
  static const LinearGradient platinumGradient = LinearGradient(
    colors: [Color(0xFF7E57C2), Color(0xFF9575CD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ============================================================================
  // OPACITY HELPERS
  // ============================================================================

  /// Get color with subtle overlay opacity
  static Color withSubtleOpacity(Color color) => color.withOpacity(0.08);

  /// Get color with medium overlay opacity
  static Color withMediumOpacity(Color color) => color.withOpacity(0.16);

  /// Get color with strong overlay opacity
  static Color withStrongOpacity(Color color) => color.withOpacity(0.32);

  /// Get color with disabled opacity
  static Color withDisabledOpacity(Color color) => color.withOpacity(0.40);

  /// Get color with backdrop opacity
  static Color withBackdropOpacity(Color color) => color.withOpacity(0.50);

  // ============================================================================
  // SHADOW COLORS
  // ============================================================================

  /// Shadow color for light theme
  static Color get shadowLight => black.withOpacity(0.08);

  /// Shadow color for medium elevation
  static Color get shadowMedium => black.withOpacity(0.12);

  /// Shadow color for high elevation
  static Color get shadowHigh => black.withOpacity(0.16);

  /// Shadow color with SPAR green tint
  static Color get shadowGreen => sparGreen.withOpacity(0.30);

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Get tier color based on loyalty tier
  static Color getTierColor(String tier) {
    switch (tier.toLowerCase()) {
      case 'silver':
        return const Color(0xFF9E9E9E);
      case 'gold':
        return sparYellow;
      case 'platinum':
        return const Color(0xFF7E57C2);
      default:
        return mediumGrey;
    }
  }

  /// Get tier gradient based on loyalty tier
  static LinearGradient getTierGradient(String tier) {
    switch (tier.toLowerCase()) {
      case 'silver':
        return silverGradient;
      case 'gold':
        return goldGradient;
      case 'platinum':
        return platinumGradient;
      default:
        return const LinearGradient(
          colors: [mediumGrey, lightGrey],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}

