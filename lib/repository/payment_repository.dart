import '../model/cart_item.dart';

class PaymentResult {
  final bool success;
  final String? errorMessage;
  PaymentResult({required this.success, this.errorMessage});
}

class PaymentRepository {
  static final PaymentRepository instance = PaymentRepository._internal();
  PaymentRepository._internal();

  static bool forceFailure = false;

  Future<PaymentResult> pay(PaymentMethod method, int amount) async {
    if (method == PaymentMethod.cashOnDelivery) {
      return PaymentResult(success: true);
    }

    await Future.delayed(const Duration(seconds: 2));

    if (forceFailure) {
      return PaymentResult(
          success: false,
          errorMessage: 'Payment could not be completed. Please try again.'
      );
    }
    return PaymentResult(success: true);
  }
}
