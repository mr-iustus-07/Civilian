import 'package:flutter/material.dart';

/// Responsive breakpoint system for Civilian
///
/// Rules:
/// - Never hardcode MediaQuery width checks inside screens.
/// - Always use Breakpoints helpers.
/// - Keep layout logic centralized.
/// - Designed for mobile-first architecture.

class Breakpoints {
  Breakpoints._();

  /*
  |--------------------------------------------------------------------------
  | WIDTH THRESHOLDS
  |--------------------------------------------------------------------------
  */

  /// Mobile devices (phones)
  static const double mobileMaxWidth = 600;

  /// Tablet devices
  static const double tabletMaxWidth = 1024;

  /// Desktop / Web
  static const double desktopMinWidth = 1025;

  /*
  |--------------------------------------------------------------------------
  | DEVICE TYPE CHECKERS
  |--------------------------------------------------------------------------
  */

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <= mobileMaxWidth;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width > mobileMaxWidth &&
      MediaQuery.of(context).size.width <= tabletMaxWidth;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopMinWidth;

  /*
  |--------------------------------------------------------------------------
  | LAYOUT HELPERS
  |--------------------------------------------------------------------------
  */

  /// Returns adaptive horizontal padding
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width <= mobileMaxWidth) return 16;
    if (width <= tabletMaxWidth) return 32;
    return 64;
  }

  /// Returns adaptive max content width (for centered layouts on web)
  static double contentMaxWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width <= tabletMaxWidth) return width;
    return 1200; // limit content stretch on large web screens
  }

  /// Grid column count for dashboard cards
  static int gridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width <= mobileMaxWidth) return 1;
    if (width <= tabletMaxWidth) return 2;
    return 4;
  }

  /*
  |--------------------------------------------------------------------------
  | NAVIGATION MODE
  |--------------------------------------------------------------------------
  */

  /// Determines whether to use BottomNavigationBar or Sidebar
  static bool useBottomNavigation(BuildContext context) {
    return isMobile(context);
  }

  static bool useSidebarNavigation(BuildContext context) {
    return isDesktop(context) || isTablet(context);
  }
}