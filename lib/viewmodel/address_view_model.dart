import 'package:flutter/material.dart';

import '../model/address.dart';
import '../repository/address_repository.dart';

class AddressViewModel extends ChangeNotifier {
  static final AddressViewModel instance = AddressViewModel._internal();

  AddressViewModel._internal() {
    AddressRepository.instance.addListener(notifyListeners);
  }

  List<Address> get addresses => AddressRepository.instance.addresses;

  void add(Address address) {
    AddressRepository.instance.add(address);
  }

  void update(Address address) {
    AddressRepository.instance.update(address);
  }

  void delete(String id) {
    AddressRepository.instance.delete(id);
  }

  void setDefault(String id) {
    AddressRepository.instance.setDefault(id);
  }

  String newId() => AddressRepository.instance.newId();
}
