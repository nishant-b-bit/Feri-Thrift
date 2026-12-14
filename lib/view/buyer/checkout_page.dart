import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../models/cart_item.dart';
import '../../services/cart_service.dart';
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
        listenable: CartService.instance,
        builder: (context, child) {
          final cart = CartService.instance;
          final breakdown = cart.breakdown;

          if (cart.items.isEmpty) {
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
                // Delivery Option Section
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

                // Payment Method Section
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

                // Dynamic Payment Cards Based on Selection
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

                // Order Summary Card
                OrderSummaryCard(breakdown: breakdown),

                const SizedBox(height: 30),

                // Place Order Button
                CustomButton(
                  text: 'Place Order',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Order placed with ${_selectedPayment.label}!'),
                        backgroundColor: AppColors.primaryGreen,
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
