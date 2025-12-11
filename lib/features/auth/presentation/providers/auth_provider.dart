import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/auth_service.dart';

/// Authentication state
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;
  final String? token;

  const AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.error,
    this.token,
  });

  /// Initial state
  const AuthState.initial()
      : isLoading = false,
        isAuthenticated = false,
        error = null,
        token = null;

  /// Loading state
  const AuthState.loading()
      : isLoading = true,
        isAuthenticated = false,
        error = null,
        token = null;

  /// Success state
  const AuthState.success(String this.token)
      : isLoading = false,
        isAuthenticated = true,
        error = null;

  /// Error state
  const AuthState.error(String this.error)
      : isLoading = false,
        isAuthenticated = false,
        token = null;

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    String? error,
    String? token,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      error: error,
      token: token ?? this.token,
    );
  }
}

/// Authentication state notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(const AuthState.initial()) {
    // Check if user is already authenticated on initialization
    _checkAuthStatus();
  }

  /// Check authentication status on app start
  Future<void> _checkAuthStatus() async {
    final isAuth = await _authService.isAuthenticated();
    if (isAuth) {
      final token = await _authService.getToken();
      state = AuthState.success(token!);
    }
  }

  /// Login with email and password
  Future<void> login({
    required String email,
    required String password,
  }) async {
    // Set loading state
    state = const AuthState.loading();

    try {
      // Call auth service
      final token = await _authService.login(
        email: email,
        password: password,
      );

      // Set success state
      state = AuthState.success(token);
    } catch (e) {
      // Set error state
      state = AuthState.error(e.toString().replaceAll('Exception: ', ''));
    }
  }

  /// Logout
  Future<void> logout() async {
    await _authService.logout();
    state = const AuthState.initial();
  }

  /// Clear error
  void clearError() {
    if (state.error != null) {
      state = state.copyWith(error: null);
    }
  }
}

/// Provider for AuthService
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

/// Provider for AuthNotifier
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthNotifier(authService);
});
