class UserModel {
  final String uid;
  final String fullName;
  final String mobileNumber;
  final String email;
  final String accountType;
  final DateTime? createdAt;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.mobileNumber,
    required this.email,
    required this.accountType,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'mobileNumber': mobileNumber,
      'email': email,
      'accountType': accountType,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      mobileNumber: map['mobileNumber'] ?? '',
      email: map['email'] ?? '',
      accountType: map['accountType'] ?? 'Thrift Explorer',
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString())
          : null,
    );
  }
}
