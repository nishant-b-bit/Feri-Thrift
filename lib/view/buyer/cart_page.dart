import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../viewmodel/cart_view_model.dart';
import '../../widgets/cart_item_card.dart';
import '../../widgets/delivery_option_selector.dart';
import '../../widgets/order_summary_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  String _formatMoney(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if ((str.length - i) % 3 == 0 && i != 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return 'NPR $buffer';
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
        title: const Text('Cart', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.black),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.logoBg,
              child: Icon(Icons.person, size: 20, color: AppColors.primaryGreen),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: CartViewModel.instance,
        builder: (context, child) {
          final cart = CartViewModel.instance;
          final breakdown = cart.breakdown;

          if (cart.items.isEmpty) {
            return _buildEmptyState();
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Shopping Bag', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
                      child: Text('${cart.count} items', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.primaryGreen.withAlpha(25), borderRadius: BorderRadius.circular(12)),
                  child: const Row(
                    children: [
                      Icon(Icons.verified_user_outlined, color: AppColors.primaryGreen, size: 20),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Thrift items are unique 1-of-1 pieces. Once sold, they are gone forever.',
                          style: TextStyle(fontSize: 12, color: AppColors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...cart.items.map((item) => CartItemCard(item: item)),
                      const SizedBox(height: 10),
                      const Text('Delivery method', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                      const SizedBox(height: 12),
                      const DeliveryOptionSelector(),
                      const SizedBox(height: 24),
                      OrderSummaryCard(breakdown: breakdown),
                      const SizedBox(height: 20),
                      Center(
                        child: Wrap(
                          spacing: 8,
                          children: [
                            TextButton(
                              onPressed: () => cart.setDiscount(200, label: 'Reward points discount'),
                              child: const Text('Test: apply NPR 200 discount', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            ),
                            TextButton(
                              onPressed: () => cart.clearDiscount(),
                              child: const Text('Test: clear discount', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: CartViewModel.instance,
        builder: (context, child) {
          final cart = CartViewModel.instance;
          final breakdown = cart.breakdown;

          if (cart.items.isEmpty) return const SizedBox.shrink();

          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    debugPrint('Proceeding to Checkout with Total: ${breakdown.total}');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.shopping_bag_outlined, size: 20),
                            SizedBox(width: 8),
                            Text('Proceed to Checkout', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        Text(_formatMoney(breakdown.total), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text('Your bag is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Browse unique thrift finds and add them here.', style: TextStyle(color: AppColors.grey)),
        ],
      ),
    );
  }
}
