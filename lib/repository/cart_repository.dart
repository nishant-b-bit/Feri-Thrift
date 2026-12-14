import 'package:flutter/material.dart';

import '../model/cart_item.dart';

class CartRepository extends ChangeNotifier {
  static final CartRepository instance = CartRepository._internal();

  CartRepository._internal() {
    _items.addAll([
      CartItem(
        id: '1',
        title: 'Vintage Carhartt Canvas Jacket',
        size: 'L',
        condition: 'Good',
        price: 3800,
        sellerName: 'Aarav Sharma',
        sellerHandle: '@aarav_thrifts',
      ),
      CartItem(
        id: '2',
        title: '90s Oversized Knitted Sweater',
        size: 'M',
        condition: 'Like New',
        price: 1950,
        sellerName: 'Maya Threads',
        sellerHandle: '@mayathreads',
      ),
    ]);
  }

  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);
  int get count => _items.length;

  DeliveryOption _deliveryOption = DeliveryOption.delivery;
  DeliveryOption get deliveryOption => _deliveryOption;

  String _selectedLocation = 'Kathmandu Valley';
  int _deliveryFee = 120;

  String get selectedLocation => _selectedLocation;
  int get deliveryFee => _deliveryOption == DeliveryOption.pickup ? 0 : _deliveryFee;

  int _discount = 0;
  String? _discountLabel;
  int get discount => _discount;
  String? get discountLabel => _discountLabel;

  void setDeliveryOption(DeliveryOption option) {
    _deliveryOption = option;
    notifyListeners();
  }

  void setLocation(String location, int fee) {
    _selectedLocation = location;
    _deliveryFee = fee;
    notifyListeners();
  }

  void setDiscount(int amount, {String? label}) {
    _discount = amount;
    _discountLabel = label;
    notifyListeners();
  }

  void clearDiscount() {
    _discount = 0;
    _discountLabel = null;
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    if (_items.isEmpty) clearDiscount();
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    clearDiscount();
    notifyListeners();
  }

  PriceBreakdown get breakdown {
    if (_items.isEmpty) {
      return const PriceBreakdown(
        itemSubtotal: 0,
        itemCount: 0,
        shippingFee: 0,
      );
    }

    final subtotal = _items.fold(0, (sum, item) => sum + item.price);
    final shipping = deliveryFee;

    int safeDiscount = _discount;
    if (safeDiscount > (subtotal + shipping)) {
      safeDiscount = subtotal + shipping;
    }

    return PriceBreakdown(
      itemSubtotal: subtotal,
      itemCount: _items.length,
      shippingFee: shipping,
      discount: safeDiscount,
      discountLabel: _discountLabel,
    );
  }
}
