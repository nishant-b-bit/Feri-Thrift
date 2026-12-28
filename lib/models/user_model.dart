class UserModel {
  final String uid;
  final String displayName;
  final String? email;
  final String? phoneNumber;
  final bool isVerified;
  final String? token;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.displayName,
    this.email,
    this.phoneNumber,
    this.isVerified = true,
    this.token,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      displayName: json['displayName'] ?? '',
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      isVerified: json['isVerified'] ?? false,
      token: json['token'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'displayName': displayName,
      'email': email,
      'phoneNumber': phoneNumber,
      'isVerified': isVerified,
      'token': token,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
