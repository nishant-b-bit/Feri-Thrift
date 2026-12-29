import 'package:feri_thrift/model/user_model.dart';

abstract class UserRepo {
  Future<UserModel> signUpUser({
    required String fullName,
    required String mobileNumber,
    required String email,
    required String password,
    required String accountType,
  });

  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<UserModel> loginWithPhoneOtp({
    required String mobileNumber,
    required String otpCode,
  });

  Future<UserModel> signInWithGoogle();

  Future<UserModel?> getUserData(String uid);
}
