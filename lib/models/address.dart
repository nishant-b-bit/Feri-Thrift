class Address {
  final String id;
  final String fullName;
  final String phone;
  final String city;
  final String street;
  final String landmark;
  final bool isDefault;

  const Address({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.street,
    this.landmark = '',
    this.isDefault = false,
  });

  Address copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? city,
    String? street,
    String? landmark,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      street: street ?? this.street,
      landmark: landmark ?? this.landmark,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  String get oneLine {
    if (landmark.trim().isEmpty) return '$street, $city';
    return '$street, $landmark, $city';
  }
}