import 'user_model.dart';

class AuthResult {
  final bool isSuccess;
  final String message;
  final UserModel? user;

  AuthResult({
    required this.isSuccess,
    required this.message,
    this.user,
  });

  factory AuthResult.success({required String message, UserModel? user}) {
    return AuthResult(
      isSuccess: true,
      message: message,
      user: user,
    );
  }

  factory AuthResult.failure({required String message}) {
    return AuthResult(
      isSuccess: false,
      message: message,
    );
  }
}
