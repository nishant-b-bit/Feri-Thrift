import '../model/user_model.dart';

abstract class UserRepo {
  Future<UserModel> signUpUser({
    required String fullName,
    required String mobileNumber,
    required String email,
    required String password,
    required String accountType,
  });

  Future<UserModel?> getUserData(String uid);

  Future<void> sendPasswordResetEmail(String email);

  Future<void> updateUserProfile(String uid, Map<String, dynamic> data);
}
