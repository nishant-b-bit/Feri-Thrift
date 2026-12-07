import 'dart:math';
import 'package:flutter/material.dart';

// ==========================================
// 1. MODELS & SERVICES
// ==========================================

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

  String get shippingLabel => shippingFee == 0
      ? 'Local Pickup'
      : 'Standard Delivery';
}

enum DeliveryOption { delivery, pickup }

class CartService extends ChangeNotifier {
  static final CartService instance = CartService._internal();

  CartService._internal() {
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

  // NEW: Chosen Location
  String _selectedLocation = 'Kathmandu Valley';
  int _deliveryFee = 120;

  String get selectedLocation => _selectedLocation;
  int get deliveryFee => _deliveryOption == DeliveryOption.pickup ? 0 : _deliveryFee;

  void setDeliveryOption(DeliveryOption option) {
    _deliveryOption = option;
    notifyListeners();
  }

  void setLocation(String location, int fee) {
    _selectedLocation = location;
    _deliveryFee = fee;
    notifyListeners();
  }

  int _discount = 0;
  String? _discountLabel;
  int get discount => _discount;
  String? get discountLabel => _discountLabel;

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

  PriceBreakdown get breakdown {
    if (_items.isEmpty) {
      return const PriceBreakdown(
        itemSubtotal: 0,
        itemCount: 0,
        shippingFee: 0,
        discount: 0,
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

// ==========================================
// 2. WIDGETS
// ==========================================

class DeliveryOptionSelector extends StatelessWidget {
  const DeliveryOptionSelector({super.key});

  final Color green = const Color(0xFF15583F);
  final Color grey = const Color(0xFF60717A);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartService.instance,
      builder: (context, child) {
        final cart = CartService.instance;
        final current = cart.deliveryOption;

        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildOption(
                    title: 'Delivery',
                    subtitle: 'To your address',
                    price: 'From NPR 120',
                    isSelected: current == DeliveryOption.delivery,
                    onTap: () => cart.setDeliveryOption(DeliveryOption.delivery),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOption(
                    title: 'Pickup',
                    subtitle: 'From seller',
                    price: 'Free',
                    isSelected: current == DeliveryOption.pickup,
                    onTap: () => cart.setDeliveryOption(DeliveryOption.pickup),
                  ),
                ),
              ],
            ),

            // Location Dropdown (Only shows if Delivery is selected)
            if (current == DeliveryOption.delivery) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: cart.selectedLocation,
                    isExpanded: true,
                    icon: Icon(Icons.keyboard_arrow_down, color: green),
                    style: TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        // Logic to change fee based on location
                        int newFee = 120;
                        if (newValue == 'Lalitpur / Bhaktapur') newFee = 150;
                        if (newValue == 'Other Cities') newFee = 250;
                        cart.setLocation(newValue, newFee);
                      }
                    },
                    items: const [
                      DropdownMenuItem(value: 'Kathmandu Valley', child: Text('Kathmandu Valley (NPR 120)')),
                      DropdownMenuItem(value: 'Lalitpur / Bhaktapur', child: Text('Lalitpur / Bhaktapur (NPR 150)')),
                      DropdownMenuItem(value: 'Other Cities', child: Text('Other Cities (NPR 250)')),
                    ],
                  ),
                ),
              ),
            ]
          ],
        );
      },
    );
  }

  Widget _buildOption({
    required String title,
    required String subtitle,
    required String price,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? green.withOpacity(0.08) : Colors.white,
          border: Border.all(
            color: isSelected ? green : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isSelected ? green : Colors.black,
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_circle, size: 16, color: green),
              ],
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 10, color: grey)),
            const SizedBox(height: 8),
            Text(
              price,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: price == 'Free' ? green : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrderSummaryCard extends StatelessWidget {
  final PriceBreakdown breakdown;

  const OrderSummaryCard({super.key, required this.breakdown});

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
    final Color green = const Color(0xFF15583F);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4EF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ORDER SUMMARY',
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          _summaryRow(
            'Items subtotal (${breakdown.itemCount} items)',
            _formatMoney(breakdown.itemSubtotal),
          ),
          const SizedBox(height: 12),

          _summaryRow(
            breakdown.shippingLabel,
            breakdown.shippingFee == 0 ? 'Free' : _formatMoney(breakdown.shippingFee),
            valueColor: breakdown.shippingFee == 0 ? green : Colors.black87,
          ),

          if (breakdown.discount > 0) ...[
            const SizedBox(height: 12),
            _summaryRow(
              breakdown.discountLabel ?? 'Discount',
              '- ${_formatMoney(breakdown.discount)}',
              valueColor: green,
            ),
          ],

          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Divider(height: 1)),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Amount', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 2),
                  Text('Includes local courier', style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
              Text(
                _formatMoney(breakdown.total),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: green),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {Color valueColor = Colors.black87}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: valueColor)),
      ],
    );
  }
}

// ==========================================
// 3. MAIN PAGE
// ==========================================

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
    final Color green = const Color(0xFF15583F);
    final Color background = const Color(0xFFFAFAF3);
    final Color textDark = const Color(0xFF171717);
    final Color grey = const Color(0xFF60717A);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text('Cart', style: TextStyle(color: textDark, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.black),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFFE7EADD),
              child: Icon(Icons.person, size: 20, color: Color(0xFF15583F)),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: CartService.instance,
        builder: (context, child) {
          final cart = CartService.instance;
          final breakdown = cart.breakdown;

          if (cart.items.isEmpty) {
            return _buildEmptyState(grey);
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Shopping Bag', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textDark)),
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
                  decoration: BoxDecoration(color: green.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Icon(Icons.verified_user_outlined, color: green, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Thrift items are unique 1-of-1 pieces. Once sold, they are gone forever.',
                          style: TextStyle(fontSize: 12, color: grey),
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
                      ...cart.items.map((item) => _buildCartItem(context, item, green, grey)).toList(),

                      const SizedBox(height: 10),

                      Text(
                        'Delivery method',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textDark),
                      ),
                      const SizedBox(height: 12),
                      const DeliveryOptionSelector(),

                      const SizedBox(height: 24),

                      OrderSummaryCard(breakdown: breakdown),

                      if (true) ...[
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
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: ListenableBuilder(
        listenable: CartService.instance,
        builder: (context, child) {
          final cart = CartService.instance;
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
                    backgroundColor: green,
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

  Widget _buildCartItem(BuildContext context, CartItem item, Color green, Color grey) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 85,
            width: 85,
            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.checkroom, color: Colors.grey.shade400),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                    InkWell(
                      onTap: () {
                        CartService.instance.removeItem(item.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Item removed')),
                        );
                      },
                      child: Icon(Icons.delete_outline, color: Colors.grey.shade500, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildTag('Size ${item.size}'),
                    const SizedBox(width: 6),
                    _buildTag('Condition: ${item.condition}'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text('${item.sellerName} (${item.sellerHandle})', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: grey)),
                    ),
                    Text(_formatMoney(item.price), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: green)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(fontSize: 10, color: Colors.black87)),
    );
  }

  Widget _buildEmptyState(Color grey) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text('Your bag is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Browse unique thrift finds and add them here.', style: TextStyle(color: grey)),
        ],
      ),
    );
  }
}