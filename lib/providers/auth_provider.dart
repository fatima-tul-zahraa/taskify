import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

/// AuthProvider — exposes Firebase auth state to the widget tree via Provider.
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  User? _user;
  bool _isLoading = false;
  String? _error;

  AuthProvider() {
    _user = _authService.currentUser;
    _authService.authStateChanges.listen((u) {
      _user = u;
      notifyListeners();
    });
  }

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }

  Future<bool> signUp(String email, String password, String name) async {
    try {
      _setLoading(true);
      _error = null;
      await _authService.signUp(
        email: email,
        password: password,
        displayName: name,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message ?? 'Sign up failed';
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> signIn(String email, String password) async {
    try {
      _setLoading(true);
      _error = null;
      await _authService.signIn(email: email, password: password);
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message ?? 'Sign in failed';
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _user = null;
    notifyListeners();
  }

  Future<bool> resetPassword(String email) async {
    try {
      _setLoading(true);
      _error = null;
      await _authService.resetPassword(email);
      return true;
    } on FirebaseAuthException catch (e) {
      _error = e.message ?? 'Reset failed';
      return false;
    } finally {
      _setLoading(false);
    }
  }
}
