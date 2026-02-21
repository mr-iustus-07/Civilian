import 'package:flutter/material.dart';
import 'breakpoints.dart';

/// ResponsiveLayout
///
/// A reusable layout wrapper that:
/// - Switches UI based on screen size
/// - Keeps content centered on web
/// - Prevents layout duplication
/// - Enforces mobile-first architecture
///
/// Usage:
/// ResponsiveLayout(
///   mobile: MobileView(),
///   tablet: TabletView(),
///   desktop: DesktopView(),
/// )
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (Breakpoints.isDesktop(context)) {
      return _buildCenteredLayout(
        context,
        child: desktop ?? tablet ?? mobile,
      );
    }

    if (Breakpoints.isTablet(context)) {
      return _buildCenteredLayout(
        context,
        child: tablet ?? mobile,
      );
    }

    return mobile;
  }

  /// Centers content on large screens with max width constraint
  Widget _buildCenteredLayout(BuildContext context,
      {required Widget child}) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Breakpoints.contentMaxWidth(context),
        ),
        child: child,
      ),
    );
  }
}