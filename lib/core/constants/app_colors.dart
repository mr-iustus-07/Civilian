import 'package:flutter/material.dart';

/// Centralized color system for Civilian.
/// 
/// Rules:
/// - Never hardcode colors inside widgets.
/// - Always use semantic color names.
/// - Keep brand colors separate from state colors.
/// - Make it future-proof for dark mode expansion.

class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  /*
  |--------------------------------------------------------------------------
  | BRAND COLORS
  |--------------------------------------------------------------------------
  */

  /// Primary brand color – Trust, Governance, Stability
  static const Color primary = Color(0xFF1E3A8A); // Deep Blue

  /// Accent color – Success, Progress
  static const Color accent = Color(0xFF10B981); // Emerald Green

  /*
  |--------------------------------------------------------------------------
  | BACKGROUND COLORS
  |--------------------------------------------------------------------------
  */

  /// App main background
  static const Color background = Color(0xFFF3F4F6); // Light Gray

  /// Surface color (cards, panels)
  static const Color surface = Color(0xFFFFFFFF); // White

  /*
  |--------------------------------------------------------------------------
  | TEXT COLORS
  |--------------------------------------------------------------------------
  */

  static const Color textPrimary = Color(0xFF111827); // Almost Black
  static const Color textSecondary = Color(0xFF6B7280); // Gray
  static const Color textInverse = Color(0xFFFFFFFF);

  /*
  |--------------------------------------------------------------------------
  | STATUS COLORS
  |--------------------------------------------------------------------------
  */

  static const Color success = Color(0xFF10B981); // Emerald
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFDC2626);   // Red
  static const Color info = Color(0xFF2563EB);    // Blue

  /*
  |--------------------------------------------------------------------------
  | SEVERITY COLORS (Civic Intelligence Layer)
  |--------------------------------------------------------------------------
  */

  static const Color severityLow = Color(0xFF22C55E);
  static const Color severityMedium = Color(0xFFF97316);
  static const Color severityHigh = Color(0xFFEF4444);
  static const Color severityCritical = Color(0xFFB91C1C);

  /*
  |--------------------------------------------------------------------------
  | BORDER & DIVIDER
  |--------------------------------------------------------------------------
  */

  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFD1D5DB);

  /*
  |--------------------------------------------------------------------------
  | DASHBOARD CHART COLORS
  |--------------------------------------------------------------------------
  */

  static const List<Color> chartPalette = [
    Color(0xFF1E3A8A),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF6366F1),
  ];
}