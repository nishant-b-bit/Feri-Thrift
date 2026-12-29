import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:feri_thrift/model/user_model.dart';
import 'package:feri_thrift/repository/user_repo.dart';

class UserRepoImpl implements UserRepo {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  UserRepoImpl({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<UserModel> signUpUser({
    required String fullName,
    required String mobileNumber,
    required String email,
    required String password,
    required String accountType,
  }) async {
    try {
      final UserCredential credential =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final User? firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw Exception('User creation failed.');
      }

      final UserModel newUser = UserModel(
        uid: firebaseUser.uid,
        fullName: fullName.trim(),
        mobileNumber: mobileNumber.trim(),
        email: email.trim(),
        accountType: accountType,
        createdAt: DateTime.now(),
      );

      await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .set(newUser.toMap());

      return newUser;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw Exception('This email is already registered.');
        case 'invalid-email':
          throw Exception('The email address format is invalid.');
        case 'weak-password':
          throw Exception('The password provided is too weak.');
        default:
          final msg = e.message ?? '';
          if (msg.contains('pigeon') || msg.contains('FirebaseAuthHostApi')) {
            throw Exception('Registration failed. Please check your details.');
          }
          throw Exception(msg.isNotEmpty ? msg : 'Registration error occurred.');
      }
    } catch (e) {
      final str = e.toString();
      if (str.contains('pigeon') || str.contains('FirebaseAuthHostApi')) {
        throw Exception('Registration failed. Please check your inputs.');
      }
      throw Exception('An unexpected error occurred.');
    }
  }

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      if (email.trim().isEmpty || password.trim().isEmpty) {
        throw Exception('Please enter both email and password.');
      }

      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final User? firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw Exception('Sign in failed.');
      }

      final UserModel? existingUser = await getUserData(firebaseUser.uid);
      if (existingUser != null) {
        return existingUser;
      }

      return UserModel(
        uid: firebaseUser.uid,
        fullName: firebaseUser.displayName ?? 'Thrift User',
        mobileNumber: firebaseUser.phoneNumber ?? '',
        email: firebaseUser.email ?? email,
        accountType: 'Thrift Explorer',
        createdAt: DateTime.now(),
      );
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-credential':
        case 'user-not-found':
        case 'wrong-password':
          throw Exception('Invalid email or password. Please check your credentials.');
        case 'invalid-email':
          throw Exception('The email address format is invalid.');
        case 'user-disabled':
          throw Exception('This account has been disabled.');
        case 'too-many-requests':
          throw Exception('Too many attempts. Please try again later.');
        case 'channel-error':
          throw Exception('Please enter both email and password.');
        default:
          final msg = e.message ?? '';
          if (msg.contains('pigeon') || msg.contains('FirebaseAuthHostApi')) {
            throw Exception('Invalid credentials or authentication error.');
          }
          throw Exception(msg.isNotEmpty ? msg : 'Authentication failed.');
      }
    } catch (e) {
      final str = e.toString();
      if (str.contains('pigeon') || str.contains('FirebaseAuthHostApi')) {
        throw Exception('Invalid credentials or authentication error.');
      }
      throw Exception('An unexpected error occurred during login.');
    }
  }

  @override
  Future<UserModel> loginWithPhoneOtp({
    required String mobileNumber,
    required String otpCode,
  }) async {
    try {
      if (otpCode.length != 6) {
        throw Exception('Invalid OTP code length.');
      }

      final uid = 'USR_${mobileNumber.trim()}';
      final UserModel? existingUser = await getUserData(uid);
      if (existingUser != null) {
        return existingUser;
      }

      return UserModel(
        uid: uid,
        fullName: 'Thrift User',
        mobileNumber: mobileNumber.trim(),
        email: '',
        accountType: 'Thrift Explorer',
        createdAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('OTP verification failed: $e');
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final uid = 'GOOG_${DateTime.now().millisecondsSinceEpoch}';
      return UserModel(
        uid: uid,
        fullName: 'Google User',
        mobileNumber: '',
        email: 'user.google@gmail.com',
        accountType: 'Thrift Explorer',
        createdAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Google Sign-In failed.');
    }
  }

  @override
  Future<UserModel?> getUserData(String uid) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('users').doc(uid).get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch user profile.');
    }
  }
}
