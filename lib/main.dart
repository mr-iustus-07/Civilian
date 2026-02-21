import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';

/// Entry point of Civilian
///
/// This file should remain stable.
/// Do NOT put business logic here.
/// Do NOT modify repeatedly.
/// All architecture is injected from here.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: CivilianApp()));
}

/// Root App Widget
class CivilianApp extends ConsumerWidget {
  const CivilianApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Civilian – Civic Intelligence Platform',

      debugShowCheckedModeBanner: false,

      /*
      |--------------------------------------------------------------------------
      | THEME CONFIGURATION
      |--------------------------------------------------------------------------
      */
      theme: AppTheme.lightTheme,

      /*
      |--------------------------------------------------------------------------
      | ROUTER CONFIGURATION
      |--------------------------------------------------------------------------
      */
      routerConfig: AppRouter.router,

      /*
      |--------------------------------------------------------------------------
      | GLOBAL BUILDER (Optional Enhancements)
      |--------------------------------------------------------------------------
      */
      builder: (context, child) {
        return ScrollConfiguration(
          behavior: const _NoGlowScrollBehavior(),
          child: child ?? const SizedBox(),
        );
      },
    );
  }
}

/// Removes scroll glow effect (cleaner web look)
class _NoGlowScrollBehavior extends ScrollBehavior {
  const _NoGlowScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
      BuildContext context,
      Widget child,
      ScrollableDetails details,
      ) {
    return child;
  }
}