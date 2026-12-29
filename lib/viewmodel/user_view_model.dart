import 'package:flutter/material.dart';
import 'package:feri_thrift/model/user_model.dart';
import 'package:feri_thrift/repository/user_repo.dart';
import 'package:feri_thrift/repository/user_repo_impl.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({UserRepo? userRepo})
      : _userRepo = userRepo ?? UserRepoImpl();

  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _currentUser;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  String _sanitizeErrorMessage(dynamic e) {
    final rawMsg = e.toString().replaceAll('Exception: ', '').trim();
    if (rawMsg.contains('pigeon') ||
        rawMsg.contains('FirebaseAuthHostApi') ||
        rawMsg.contains('firebase_auth_platform_interface')) {
      return 'Invalid credentials or authentication error. Please try again.';
    }
    return rawMsg.isNotEmpty ? rawMsg : 'An authentication error occurred.';
  }

  Future<bool> signUp({
    required String fullName,
    required String mobileNumber,
    required String email,
    required String password,
    required String accountType,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _userRepo.signUpUser(
        fullName: fullName,
        mobileNumber: mobileNumber,
        email: email,
        password: password,
        accountType: accountType,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _sanitizeErrorMessage(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _userRepo.loginWithEmailPassword(
        email: email,
        password: password,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _sanitizeErrorMessage(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> sendOtp({required String destination}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1000));
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> verifyOtp({
    required String mobileNumber,
    required String otpCode,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _userRepo.loginWithPhoneOtp(
        mobileNumber: mobileNumber,
        otpCode: otpCode,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _sanitizeErrorMessage(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await _userRepo.signInWithGoogle();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _sanitizeErrorMessage(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
