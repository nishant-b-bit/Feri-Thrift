import 'cart_item.dart';
import 'address.dart';

enum PaymentStatus { paid, unpaid }
enum OrderStatus { placed, paid, shipped, delivered, cancelled }

class Order {
  final String id;
  final List<CartItem> items;
  final PriceBreakdown breakdown;
  final DeliveryOption deliveryOption;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final OrderStatus status;
  final DateTime createdAt;
  final bool collectOnDelivery;
  final int amountToCollect;
  final Address? deliveryAddress;

  Order({
    required this.id,
    required this.items,
    required this.breakdown,
    required this.deliveryOption,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.status,
    required this.createdAt,
    required this.collectOnDelivery,
    required this.amountToCollect,
    this.deliveryAddress,
  });
}