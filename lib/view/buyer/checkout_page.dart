import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../model/cart_item.dart';
import '../../model/order.dart';
import '../../repository/address_repository.dart';
import '../../repository/order_repository.dart';
import '../../viewmodel/cart_view_model.dart';
import '../../widgets/agent_payment_card.dart';
import '../../widgets/card_payment_card.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/delivery_option_selector.dart';
import '../../widgets/order_summary_card.dart';
import '../../widgets/qr_payment_card.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  PaymentMethod _selectedPayment = PaymentMethod.cashOnDelivery;
  bool _isProcessing = false;

  String _getButtonLabel(DeliveryOption option) {
    if (option == DeliveryOption.pickup) {
      return 'Confirm Pickup Order';
    }
    switch (_selectedPayment) {
      case PaymentMethod.cashOnDelivery:
        return 'Proceed with COD';
      case PaymentMethod.esewa:
      case PaymentMethod.khalti:
        return 'Confirm Payment & Order';
      case PaymentMethod.card:
        return 'Pay & Place Order';
      case PaymentMethod.agent:
        return 'Submit Deposit & Order';
    }
  }

  void _placeOrder() async {
    final cart = CartViewModel.instance;
    if (cart.items.isEmpty) return;

    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    final address = AddressRepository.instance.defaultAddress;
    final order = OrderRepository.instance.createOrder(_selectedPayment, address);

    cart.clearCart();

    setState(() => _isProcessing = false);

    _showOrderSuccessDialog(order);
  }

  void _showOrderSuccessDialog(Order order) {
    final isPickup = order.deliveryOption == DeliveryOption.pickup;
    final isCod = order.paymentMethod == PaymentMethod.cashOnDelivery;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: AppColors.background,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withAlpha(30),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.primaryGreen,
                size: 55,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Order Placed Successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Order ID: ${order.id}',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _dialogRow('Method', order.paymentMethod.label),
                  const SizedBox(height: 6),
                  _dialogRow('Fulfillment', isPickup ? 'Seller Pickup' : 'Standard Delivery'),
                  const SizedBox(height: 6),
                  _dialogRow(
                    'Status',
                    isCod ? 'Collect Cash on Delivery' : (isPickup ? 'Pay on Pickup' : 'Paid Online'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Continue Shopping',
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              height: 50,
              borderRadius: 25,
            ),
          ],
        ),
      ),
    );
  }

  Widget _dialogRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListenableBuilder(
        listenable: CartViewModel.instance,
        builder: (context, child) {
          final cart = CartViewModel.instance;
          final breakdown = cart.breakdown;

          if (cart.items.isEmpty && !_isProcessing) {
            return const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(fontSize: 16, color: AppColors.grey),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delivery Option',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                const DeliveryOptionSelector(),
                const SizedBox(height: 24),
                const Text(
                  'Payment Method',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: PaymentMethod.values.map((method) {
                      final isSelected = _selectedPayment == method;
                      return ListTile(
                        leading: Icon(
                          method.icon,
                          color: isSelected ? AppColors.primaryGreen : AppColors.grey,
                        ),
                        title: Text(
                          method.label,
                          style: TextStyle(
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected ? AppColors.primaryGreen : AppColors.textDark,
                          ),
                        ),
                        subtitle: Text(
                          method.description,
                          style: const TextStyle(fontSize: 11, color: AppColors.grey),
                        ),
                        trailing: Radio<PaymentMethod>(
                          value: method,
                          groupValue: _selectedPayment,
                          activeColor: AppColors.primaryGreen,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedPayment = val);
                            }
                          },
                        ),
                        onTap: () => setState(() => _selectedPayment = method),
                      );
                    }).toList(),
                  ),
                ),
                if (_selectedPayment == PaymentMethod.card)
                  const CardPaymentCard(),
                if (_selectedPayment == PaymentMethod.esewa ||
                    _selectedPayment == PaymentMethod.khalti)
                  QrPaymentCard(
                    method: _selectedPayment,
                    amount: breakdown.total,
                  ),
                if (_selectedPayment == PaymentMethod.agent)
                  AgentPaymentCard(
                    amount: breakdown.total,
                  ),
                const SizedBox(height: 24),
                OrderSummaryCard(breakdown: breakdown),
                const SizedBox(height: 30),
                CustomButton(
                  text: _getButtonLabel(cart.deliveryOption),
                  isLoading: _isProcessing,
                  onPressed: _placeOrder,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
