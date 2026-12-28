import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../models/auth_result.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  LoginViewModel({AuthRepository? repository})
      : _repository = repository ?? AuthRepositoryImpl();

  // ---------- State Properties ----------
  bool _useMobile = true;
  bool _usePassword = false;
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  // ---------- Getters ----------
  bool get useMobile => _useMobile;
  bool get usePassword => _usePassword;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  UserModel? get currentUser => _repository.currentUser;

  // ---------- State Mutators ----------
  void toggleMobileEmail(bool mobile) {
    _useMobile = mobile;
    _errorMessage = null;
    notifyListeners();
  }

  void togglePasswordMode() {
    _usePassword = !_usePassword;
    _errorMessage = null;
    notifyListeners();
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  // ---------- Business Logic / Commands ----------

  /// Request OTP for phone or email
  Future<AuthResult> sendOtp(String destination) async {
    _setLoading(true);

    final result = await _repository.requestOtp(
      destination: destination,
      isMobile: _useMobile,
    );

    _setLoading(false);

    if (result.isSuccess) {
      _successMessage = result.message;
    } else {
      _errorMessage = result.message;
    }
    notifyListeners();
    return result;
  }

  /// Verify 6-digit OTP code
  Future<AuthResult> verifyOtp(String destination, String otpCode) async {
    _setLoading(true);

    final result = await _repository.verifyOtp(
      destination: destination,
      otpCode: otpCode,
    );

    _setLoading(false);

    if (result.isSuccess) {
      _successMessage = result.message;
    } else {
      _errorMessage = result.message;
    }
    notifyListeners();
    return result;
  }

  /// Login with Password
  Future<AuthResult> loginWithPassword(String identifier, String password) async {
    _setLoading(true);

    final result = await _repository.loginWithPassword(
      identifier: identifier,
      password: password,
    );

    _setLoading(false);

    if (result.isSuccess) {
      _successMessage = result.message;
    } else {
      _errorMessage = result.message;
    }
    notifyListeners();
    return result;
  }

  /// Sign In with Google
  Future<AuthResult> signInWithGoogle() async {
    _setLoading(true);

    final result = await _repository.signInWithGoogle();

    _setLoading(false);

    if (result.isSuccess) {
      _successMessage = result.message;
    } else {
      _errorMessage = result.message;
    }
    notifyListeners();
    return result;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    _errorMessage = null;
    notifyListeners();
  }
}
