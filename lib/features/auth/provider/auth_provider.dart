import 'package:flutter_riverpod/flutter_riverpod.dart';

/// User Role Enum
enum UserRole {
  citizen,
  officer,
}

/// Auth State
///
/// Holds:
/// - Authentication status
/// - User role
/// - Token (future use)
/// - Loading state
/// - Error message
class AuthState {
  final bool isAuthenticated;
  final UserRole? role;
  final String? accessToken;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.isAuthenticated = false,
    this.role,
    this.accessToken,
    this.isLoading = false,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    UserRole? role,
    String? accessToken,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      role: role ?? this.role,
      accessToken: accessToken ?? this.accessToken,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// Auth Notifier
///
/// Responsibilities:
/// - Login
/// - Logout
/// - Token handling (future)
/// - Role assignment
/// - Session restore (future)
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /*
  |--------------------------------------------------------------------------
  | LOGIN
  |--------------------------------------------------------------------------
  */

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      // 🔥 Replace with real API call later
      await Future.delayed(const Duration(seconds: 2));

      // Demo logic: officer email contains "officer"
      final role = email.contains("officer")
          ? UserRole.officer
          : UserRole.citizen;

      state = state.copyWith(
        isAuthenticated: true,
        role: role,
        accessToken: "demo-token",
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Authentication failed",
      );
    }
  }

  /*
  |--------------------------------------------------------------------------
  | LOGOUT
  |--------------------------------------------------------------------------
  */

  Future<void> logout() async {
    state = const AuthState();
  }

  /*
  |--------------------------------------------------------------------------
  | RESTORE SESSION (For Splash)
  |--------------------------------------------------------------------------
  */

  Future<void> restoreSession() async {
    try {
      state = state.copyWith(isLoading: true);

      // 🔥 Replace with secure storage token check
      await Future.delayed(const Duration(seconds: 1));

      final bool hasToken = true; // Demo

      if (hasToken) {
        state = state.copyWith(
          isAuthenticated: true,
          role: UserRole.citizen,
          accessToken: "stored-token",
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isAuthenticated: false,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isAuthenticated: false,
        isLoading: false,
      );
    }
  }
}

/// Riverpod Provider
final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);