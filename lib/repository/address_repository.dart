import 'package:flutter/foundation.dart';

import '../model/address.dart';

class AddressRepository extends ChangeNotifier {
  static final AddressRepository instance = AddressRepository._internal();

  AddressRepository._internal() {
    _addresses.addAll([
      const Address(
        id: '1',
        fullName: 'Pemba Sherpa',
        phone: '9841234567',
        city: 'Kathmandu',
        street: 'Baneshwor-10',
        landmark: 'Near Everest Hotel',
        isDefault: true,
      ),
      const Address(
        id: '2',
        fullName: 'Pemba Sherpa',
        phone: '9812345678',
        city: 'Lalitpur',
        street: 'Pulchowk Ward 3',
        landmark: '',
      ),
    ]);
  }

  final List<Address> _addresses = [];
  List<Address> get addresses => List.unmodifiable(_addresses);

  Address? get defaultAddress {
    try {
      return _addresses.firstWhere((a) => a.isDefault);
    } catch (e) {
      return _addresses.isNotEmpty ? _addresses.first : null;
    }
  }

  String newId() => DateTime.now().millisecondsSinceEpoch.toString();

  void add(Address address) {
    if (_addresses.isEmpty) address = address.copyWith(isDefault: true);
    if (address.isDefault) {
      for (int i = 0; i < _addresses.length; i++) {
        _addresses[i] = _addresses[i].copyWith(isDefault: false);
      }
    }
    _addresses.add(address);
    notifyListeners();
  }

  void update(Address address) {
    final index = _addresses.indexWhere((a) => a.id == address.id);
    if (index != -1) {
      if (address.isDefault) {
        for (int i = 0; i < _addresses.length; i++) {
          _addresses[i] = _addresses[i].copyWith(isDefault: false);
        }
      }
      _addresses[index] = address;
      notifyListeners();
    }
  }

  void delete(String id) {
    final index = _addresses.indexWhere((a) => a.id == id);
    if (index != -1) {
      final wasDefault = _addresses[index].isDefault;
      _addresses.removeAt(index);
      if (wasDefault && _addresses.isNotEmpty) {
        _addresses[0] = _addresses[0].copyWith(isDefault: true);
      }
      notifyListeners();
    }
  }

  void setDefault(String id) {
    for (int i = 0; i < _addresses.length; i++) {
      _addresses[i] = _addresses[i].copyWith(isDefault: _addresses[i].id == id);
    }
    notifyListeners();
  }
}
