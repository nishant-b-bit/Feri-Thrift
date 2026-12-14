import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';
import '../models/address.dart';
import 'cart_service.dart';

class OrderService extends ChangeNotifier {
  static final OrderService instance = OrderService._internal();
  OrderService._internal();

  final List<Order> _orders = [];
  List<Order> get orders => List.unmodifiable(_orders);

  Order createOrder(PaymentMethod method, Address? address) {
    final isCod = method == PaymentMethod.cashOnDelivery;
    final isPickup = CartService.instance.deliveryOption == DeliveryOption.pickup;
    final cart = CartService.instance;

    final order = Order(
      id: 'FT-${Random().nextInt(900000) + 100000}',
      items: List.from(cart.items),
      breakdown: cart.breakdown,
      deliveryOption: cart.deliveryOption,
      paymentMethod: method,
      paymentStatus: (isCod || isPickup) ? PaymentStatus.unpaid : PaymentStatus.paid,
      status: (isCod || isPickup) ? OrderStatus.placed : OrderStatus.paid,
      createdAt: DateTime.now(),
      collectOnDelivery: (isCod || isPickup),
      amountToCollect: (isCod || isPickup) ? cart.breakdown.total : 0,
      deliveryAddress: address,
    );

    _orders.add(order);
    notifyListeners();
    return order;
  }


  void anonymiseUserOrders() {
    for (int i = 0; i < _orders.length; i++) {
      final o = _orders[i];
      _orders[i] = Order(
        id: o.id,
        items: o.items,
        breakdown: o.breakdown,
        deliveryOption: o.deliveryOption,
        paymentMethod: o.paymentMethod,
        paymentStatus: o.paymentStatus,
        status: o.status,
        createdAt: o.createdAt,
        collectOnDelivery: o.collectOnDelivery,
        amountToCollect: o.amountToCollect,
        deliveryAddress: null, // Remove address for privacy
      );
    }
    notifyListeners();
  }
}