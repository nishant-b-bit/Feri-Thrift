import 'package:flutter/material.dart';

import '../model/cart_item.dart';
import '../repository/cart_repository.dart';

class CartViewModel extends ChangeNotifier {
  static final CartViewModel instance = CartViewModel._internal();

  CartViewModel._internal() {
    CartRepository.instance.addListener(notifyListeners);
  }

  List<CartItem> get items => CartRepository.instance.items;
  int get count => CartRepository.instance.count;
  DeliveryOption get deliveryOption => CartRepository.instance.deliveryOption;
  String get selectedLocation => CartRepository.instance.selectedLocation;
  int get deliveryFee => CartRepository.instance.deliveryFee;
  int get discount => CartRepository.instance.discount;
  String? get discountLabel => CartRepository.instance.discountLabel;
  PriceBreakdown get breakdown => CartRepository.instance.breakdown;

  void setDeliveryOption(DeliveryOption option) {
    CartRepository.instance.setDeliveryOption(option);
  }

  void setLocation(String location, int fee) {
    CartRepository.instance.setLocation(location, fee);
  }

  void setDiscount(int amount, {String? label}) {
    CartRepository.instance.setDiscount(amount, label: label);
  }

  void clearDiscount() {
    CartRepository.instance.clearDiscount();
  }

  void removeItem(String id) {
    CartRepository.instance.removeItem(id);
  }

  void clearCart() {
    CartRepository.instance.clearCart();
  }
}
