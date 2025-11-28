import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../auth/auth_services.dart';

enum AuthStatus { success, userNotFound, wrongPassword, failure }

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isInitializing = true;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isInitializing => _isInitializing;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  StreamSubscription<AuthState>? _authStateSubscription;

  AuthViewModel() {
    _checkAuthState();
    _listenToAuthState();
  }

  void _listenToAuthState() {
    _authStateSubscription = _authService.authStateChanges.listen((data) {
      final user = data.session?.user;
      if (user != null) {
        _currentUser = UserModel(id: user.id, email: user.email!);
      } else {
        _currentUser = null;
      }
      _isInitializing = false;
      notifyListeners();
    });
  }

  // Check initial auth state
  void _checkAuthState() {
    final user = _authService.currentUser;
    if (user != null) {
      _currentUser = UserModel(id: user.id, email: user.email!);
      notifyListeners();
    }
  }

  // Sign up
  Future<bool> signUp({required String email, required String password}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final user = await _authService.signUp(email: email, password: password);

      if (user != null) {
        _currentUser = user;
        _setLoading(false);
        return true;
      }
      _setLoading(false);
      return false;
    } catch (e) {
      if (e is AuthException) {
        _errorMessage = e.message;
      } else {
        _errorMessage = 'An unexpected error occurred: ${e.toString()}';
      }
      _setLoading(false);
      return false;
    }
  }

  Future<AuthStatus> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final user = await _authService.signIn(email: email, password: password);

      if (user != null) {
        _currentUser = user;
        _setLoading(false);
        return AuthStatus.success;
      }
      _setLoading(false);
      return AuthStatus.failure;
    } catch (e) {
      _setLoading(false);
      if (e is AuthException) {
        _errorMessage = e.message;
        if (e.message.toLowerCase().contains('invalid login credentials')) {
          return AuthStatus.wrongPassword;
        } else if (e.message.toLowerCase().contains('user not found') ||
            e.message.toLowerCase().contains('email not found')) {
          return AuthStatus.userNotFound;
        }
        return AuthStatus.failure;
      } else {
        _errorMessage = 'An unexpected error occurred: ${e.toString()}';
        return AuthStatus.failure;
      }
    }
  }

  // Sign out
  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _authService.signOut();
      _currentUser = null;
      _setLoading(false);
    } catch (e) {
      if (e is AuthException) {
        _errorMessage = e.message;
      } else {
        _errorMessage = 'An unexpected error occurred: ${e.toString()}';
      }
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }
}
