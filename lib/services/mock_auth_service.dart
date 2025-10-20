import 'package:flutter/foundation.dart';

class MockUser {
  final String uid;
  final String email;
  final String fullName;
  final String? profileImage;
  final String? phoneNumber;
  final String? address;
  final DateTime createdAt;

  MockUser({
    required this.uid,
    required this.email,
    required this.fullName,
    this.profileImage,
    this.phoneNumber,
    this.address,
    required this.createdAt,
  });
}

class MockAuthService extends ChangeNotifier {
  static final MockAuthService _instance = MockAuthService._internal();
  factory MockAuthService() => _instance;
  MockAuthService._internal();

  MockUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  MockUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  // Mock sign up
  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // Mock validation
      if (email.isEmpty || password.isEmpty || fullName.isEmpty) {
        _errorMessage = 'Please fill in all fields';
        _isLoading = false;
        return false;
      }

      if (password.length < 6) {
        _errorMessage = 'Password must be at least 6 characters';
        _isLoading = false;
        return false;
      }

      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _errorMessage = 'Please enter a valid email';
        _isLoading = false;
        return false;
      }

      // Mock successful signup
      _currentUser = MockUser(
        uid: 'mock_uid_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        fullName: fullName,
        createdAt: DateTime.now(),
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Sign up failed: ${e.toString()}';
      _isLoading = false;
      return false;
    }
  }

  // Mock sign in
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock validation
      if (email.isEmpty || password.isEmpty) {
        _errorMessage = 'Please fill in all fields';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _errorMessage = 'Please enter a valid email';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Mock successful signin
      _currentUser = MockUser(
        uid: 'mock_uid_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        fullName: 'Hajer Alroshdi',
        createdAt: DateTime.now(),
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Sign in failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Mock sign out
  Future<void> signOut() async {
    try {
      _isLoading = true;
      
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      
      _currentUser = null;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Sign out failed: ${e.toString()}';
      _isLoading = false;
    }
  }

  // Mock password reset
  Future<bool> resetPassword(String email) async {
    try {
      _isLoading = true;
      _errorMessage = null;

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      if (email.isEmpty) {
        _errorMessage = 'Please enter your email';
        _isLoading = false;
        return false;
      }

      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _errorMessage = 'Please enter a valid email';
        _isLoading = false;
        return false;
      }

      _isLoading = false;
      return true;
    } catch (e) {
      _errorMessage = 'Password reset failed: ${e.toString()}';
      _isLoading = false;
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
