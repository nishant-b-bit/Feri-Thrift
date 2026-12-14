import 'dart:math';
import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String title;
  final String size;
  final String condition;
  final int price;
  final String sellerName;
  final String sellerHandle;

  CartItem({
    required this.id,
    required this.title,
    required this.size,
    required this.condition,
    required this.price,
    required this.sellerName,
    required this.sellerHandle,
  });
}

class PriceBreakdown {
  final int itemSubtotal;
  final int itemCount;
  final int shippingFee;
  final int discount;
  final String? discountLabel;

  const PriceBreakdown({
    required this.itemSubtotal,
    required this.itemCount,
    required this.shippingFee,
    this.discount = 0,
    this.discountLabel,
  });

  int get total => max(0, itemSubtotal + shippingFee - discount);
  bool get isFreeShipping => shippingFee == 0;
  String get shippingLabel => shippingFee == 0 ? 'Local Pickup' : 'Standard Delivery';
}

enum DeliveryOption { delivery, pickup }

enum PaymentMethod {
  card,
  esewa,
  khalti,
  agent,
  cashOnDelivery;

  String get label {
    switch (this) {
      case PaymentMethod.card: return 'Credit / Debit Card';
      case PaymentMethod.esewa: return 'eSewa';
      case PaymentMethod.khalti: return 'Khalti';
      case PaymentMethod.agent: return 'Agent / Bank Deposit';
      case PaymentMethod.cashOnDelivery: return 'Cash on Delivery';
    }
  }

  String get description {
    switch (this) {
      case PaymentMethod.card: return 'Visa, Mastercard, etc.';
      case PaymentMethod.esewa: return 'Mobile wallet QR scan';
      case PaymentMethod.khalti: return 'Mobile wallet QR scan';
      case PaymentMethod.agent: return 'Pay via local agent counter or bank';
      case PaymentMethod.cashOnDelivery: return 'Pay when you receive';
    }
  }

  IconData get icon {
    switch (this) {
      case PaymentMethod.card: return Icons.credit_card;
      case PaymentMethod.esewa: return Icons.account_balance_wallet;
      case PaymentMethod.khalti: return Icons.phone_android;
      case PaymentMethod.agent: return Icons.storefront;
      case PaymentMethod.cashOnDelivery: return Icons.local_shipping;
    }
  }
}
