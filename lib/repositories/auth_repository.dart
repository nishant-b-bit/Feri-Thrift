import 'dart:async';
import '../models/user_model.dart';
import '../models/auth_result.dart';

abstract class AuthRepository {
  Future<AuthResult> requestOtp({
    required String destination,
    required bool isMobile,
  });

  Future<AuthResult> verifyOtp({
    required String destination,
    required String otpCode,
  });

  Future<AuthResult> loginWithPassword({
    required String identifier,
    required String password,
  });

  Future<AuthResult> signInWithGoogle();

  Future<void> logout();

  UserModel? get currentUser;
}

class AuthRepositoryImpl implements AuthRepository {
  UserModel? _cachedUser;

  @override
  UserModel? get currentUser => _cachedUser;

  @override
  Future<AuthResult> requestOtp({
    required String destination,
    required bool isMobile,
  }) async {
    // Simulate remote network delay
    await Future.delayed(const Duration(milliseconds: 1000));

    if (isMobile) {
      if (destination.length != 10 || !destination.startsWith('9')) {
        return AuthResult.failure(
          message: 'Please enter a valid 10-digit mobile number starting with 9.',
        );
      }
      return AuthResult.success(
        message: '6-digit SMS code sent to +977 $destination',
      );
    } else {
      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(destination)) {
        return AuthResult.failure(
          message: 'Please enter a valid email address.',
        );
      }
      return AuthResult.success(
        message: 'Verification code sent to $destination',
      );
    }
  }

  @override
  Future<AuthResult> verifyOtp({
    required String destination,
    required String otpCode,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));

    if (otpCode.length != 6) {
      return AuthResult.failure(
        message: 'OTP must be exactly 6 digits.',
      );
    }

    _cachedUser = UserModel(
      uid: 'USR_${DateTime.now().millisecondsSinceEpoch}',
      phoneNumber: !destination.contains('@') ? destination : null,
      email: destination.contains('@') ? destination : null,
      displayName: destination.contains('@')
          ? destination.split('@').first
          : 'Thrift User',
      isVerified: true,
      token: 'jwt_token_${DateTime.now().millisecondsSinceEpoch}',
    );

    return AuthResult.success(
      message: 'Authentication successful! Welcome to Feri Thrift.',
      user: _cachedUser,
    );
  }

  @override
  Future<AuthResult> loginWithPassword({
    required String identifier,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));

    if (password.length < 6) {
      return AuthResult.failure(
        message: 'Password must be at least 6 characters long.',
      );
    }

    _cachedUser = UserModel(
      uid: 'USR_${DateTime.now().millisecondsSinceEpoch}',
      phoneNumber: !identifier.contains('@') ? identifier : null,
      email: identifier.contains('@') ? identifier : null,
      displayName: identifier.contains('@') ? identifier.split('@').first : 'Thrift Seller',
      isVerified: true,
      token: 'jwt_token_${DateTime.now().millisecondsSinceEpoch}',
    );

    return AuthResult.success(
      message: 'Logged in successfully.',
      user: _cachedUser,
    );
  }

  @override
  Future<AuthResult> signInWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 1200));

    _cachedUser = UserModel(
      uid: 'GOOG_${DateTime.now().millisecondsSinceEpoch}',
      email: 'user.google@gmail.com',
      displayName: 'Google User',
      isVerified: true,
      token: 'google_token_${DateTime.now().millisecondsSinceEpoch}',
    );

    return AuthResult.success(
      message: 'Google sign-in successful.',
      user: _cachedUser,
    );
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _cachedUser = null;
  }
}
