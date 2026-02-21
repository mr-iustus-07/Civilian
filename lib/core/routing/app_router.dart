// import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Import feature screens
/// (For now, create empty placeholder screens if not implemented yet)
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/login_screen.dart';

import '../../features/citizen/presentation/home_screen.dart';
import '../../features/citizen/presentation/report_issue_screen.dart';
import '../../features/citizen/presentation/ai_result_screen.dart';
import '../../features/citizen/presentation/my_complaints_screen.dart';
import '../../features/citizen/presentation/map_view_screen.dart';

import '../../features/officer/presentation/dashboard_screen.dart';
import '../../features/officer/presentation/complaints_table_screen.dart';
import '../../features/officer/presentation/analytics_screen.dart';
import '../../features/officer/presentation/heatmap_screen.dart';

/// Centralized App Router
///
/// Goals:
/// - Define all routes once
/// - Avoid modifying later
/// - Support mobile + web
/// - Clean navigation separation
/// - Scalable for future roles

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,

    routes: [

      /*
      |--------------------------------------------------------------------------
      | AUTH ROUTES
      |--------------------------------------------------------------------------
      */

      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      /*
      |--------------------------------------------------------------------------
      | CITIZEN ROUTES
      |--------------------------------------------------------------------------
      */

      GoRoute(
        path: '/home',
        name: 'citizenHome',
        builder: (context, state) => const HomeScreen(),
      ),

      GoRoute(
        path: '/report',
        name: 'reportIssue',
        builder: (context, state) => const ReportIssueScreen(),
      ),

      GoRoute(
        path: '/ai-result',
        name: 'aiResult',
        builder: (context, state) {
          final complaint = state.extra ;
          return AiResultScreen(complaint: complaint);
        },
      ),

      GoRoute(
        path: '/my-complaints',
        name: 'myComplaints',
        builder: (context, state) => const MyComplaintsScreen(),
      ),

      GoRoute(
        path: '/map',
        name: 'mapView',
        builder: (context, state) => const MapViewScreen(),
      ),

      /*
      |--------------------------------------------------------------------------
      | OFFICER ROUTES (WEB DASHBOARD)
      |--------------------------------------------------------------------------
      */

      GoRoute(
        path: '/officer/dashboard',
        name: 'officerDashboard',
        builder: (context, state) => const DashboardScreen(),
      ),

      GoRoute(
        path: '/officer/complaints',
        name: 'officerComplaints',
        builder: (context, state) => const ComplaintsTableScreen(),
      ),

      GoRoute(
        path: '/officer/analytics',
        name: 'officerAnalytics',
        builder: (context, state) => const AnalyticsScreen(),
      ),

      GoRoute(
        path: '/officer/heatmap',
        name: 'officerHeatmap',
        builder: (context, state) => const HeatmapScreen(),
      ),
    ],
  );
}