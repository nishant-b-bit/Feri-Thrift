import 'package:flutter/material.dart';
import '../model/user_model.dart';
import '../repository/user_repo.dart';
import '../repository/user_repo_impl.dart';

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
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
