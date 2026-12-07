import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../models/address.dart';           // Added
import '../../services/address_service.dart'; // Added
import '../Profile/address_book_page.dart';  // Added (Capital P)

// ==========================================
// 1. MODELS & ENUMS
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
  String get shippingLabel => shippingFee == 0 ? 'Local Pickup' : 'Standard Delivery';
}

enum DeliveryOption { delivery, pickup }

enum PaymentMethod {
  card,
  esewa,
  khalti,
  cashOnDelivery;

  String get label {
    switch (this) {
      case PaymentMethod.card: return 'Credit / Debit Card';
      case PaymentMethod.esewa: return 'eSewa';
      case PaymentMethod.khalti: return 'Khalti';
      case PaymentMethod.cashOnDelivery: return 'Cash on Delivery';
    }
  }

  String get description {
    switch (this) {
      case PaymentMethod.card: return 'Visa, Mastercard, etc.';
      case PaymentMethod.esewa: return 'Mobile wallet';
      case PaymentMethod.khalti: return 'Mobile wallet';
      case PaymentMethod.cashOnDelivery: return 'Pay when you receive';
    }
  }

  IconData get icon {
    switch (this) {
      case PaymentMethod.card: return Icons.credit_card;
      case PaymentMethod.esewa: return Icons.account_balance_wallet;
      case PaymentMethod.khalti: return Icons.phone_android;
      case PaymentMethod.cashOnDelivery: return Icons.local_shipping;
    }
  }
}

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
  final Address? deliveryAddress; // <-- Added field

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
    this.deliveryAddress, // <-- Added field
  });
}

// ==========================================
// 2. SERVICES
// ==========================================

class CartService extends ChangeNotifier {
  static final CartService instance = CartService._internal();
  CartService._internal() {
    _items.addAll([
      CartItem(id: '1', title: 'Vintage Carhartt Canvas Jacket', size: 'L', condition: 'Good', price: 3800, sellerName: 'Aarav', sellerHandle: '@aarav'),
      CartItem(id: '2', title: '90s Oversized Knitted Sweater', size: 'M', condition: 'Like New', price: 1950, sellerName: 'Maya', sellerHandle: '@maya'),
    ]);
  }

  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);
  int get count => _items.length;

  DeliveryOption _deliveryOption = DeliveryOption.delivery;
  DeliveryOption get deliveryOption => _deliveryOption;
  void setDeliveryOption(DeliveryOption o) { _deliveryOption = o; notifyListeners(); }

  PriceBreakdown get breakdown {
    if (_items.isEmpty) return const PriceBreakdown(itemSubtotal: 0, itemCount: 0, shippingFee: 0);
    final subtotal = _items.fold(0, (sum, item) => sum + item.price);
    final shipping = _deliveryOption == DeliveryOption.delivery ? 120 : 0;
    return PriceBreakdown(itemSubtotal: subtotal, itemCount: _items.length, shippingFee: shipping);
  }

  void clear() { _items.clear(); notifyListeners(); }
}

class PaymentResult {
  final bool success;
  final String? errorMessage;
  PaymentResult({required this.success, this.errorMessage});
}

class PaymentService {
  static final PaymentService instance = PaymentService._internal();
  PaymentService._internal();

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

class OrderService extends ChangeNotifier {
  static final OrderService instance = OrderService._internal();
  OrderService._internal();

  final List<Order> _orders = [];
  List<Order> get orders => List.unmodifiable(_orders);

  // Added Address parameter to createOrder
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
      deliveryAddress: address, // <-- Passed to Order
    );

    _orders.add(order);
    notifyListeners();
    return order;
  }
}

// ==========================================
// 3. UI WIDGETS
// ==========================================

class PaymentMethodTile extends StatelessWidget {
  final PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentMethodTile({
    super.key,
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xFF15583F);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? green.withOpacity(0.05) : Colors.white,
          border: Border.all(
            color: isSelected ? green : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(method.icon, color: isSelected ? green : Colors.grey.shade600),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(method.label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isSelected ? green : Colors.black)),
                  const SizedBox(height: 2),
                  Text(method.description, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: green),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. CHECKOUT PAGE
// ==========================================

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  PaymentMethod _selectedMethod = PaymentMethod.esewa;
  bool _isProcessing = false;

  // --- NEW ADDRESS STATE ---
  Address? _selectedAddress;

  final Color green = const Color(0xFF15583F);
  final Color background = const Color(0xFFFAFAF3);

  @override
  void initState() {
    super.initState();
    // Pre-select the default address
    _selectedAddress = AddressService.instance.defaultAddress;
    AddressService.instance.addListener(_checkAddressValidity);
  }

  @override
  void dispose() {
    AddressService.instance.removeListener(_checkAddressValidity);
    super.dispose();
  }

  // If the selected address is deleted, fallback to default
  void _checkAddressValidity() {
    if (_selectedAddress != null && !AddressService.instance.addresses.any((a) => a.id == _selectedAddress!.id)) {
      setState(() => _selectedAddress = AddressService.instance.defaultAddress);
    }
  }
  // --------------------------

  String _formatMoney(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if ((str.length - i) % 3 == 0 && i != 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return 'NPR $buffer';
  }

  void _processPayment() async {
    final isPickup = CartService.instance.deliveryOption == DeliveryOption.pickup;

    if (isPickup) {
      _finalizeOrder();
      return;
    }

    if (_selectedMethod == PaymentMethod.cashOnDelivery) {
      _finalizeOrder();
      return;
    }

    _showPaymentGatewayPopup();
  }

  void _showPaymentGatewayPopup() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              left: 20, right: 20, top: 20
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),

              Text(
                _selectedMethod == PaymentMethod.card ? 'Enter Card Details' : 'Scan to Pay with ${_selectedMethod.label}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              if (_selectedMethod == PaymentMethod.esewa || _selectedMethod == PaymentMethod.khalti)
                _buildQRCodeView()
              else if (_selectedMethod == PaymentMethod.card)
                _buildCardForm(),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _finalizeOrder();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedMethod == PaymentMethod.esewa ? const Color(0xFF60BB46) :
                    _selectedMethod == PaymentMethod.khalti ? const Color(0xFF5C2D91) :
                    green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text(
                    'Pay ${_formatMoney(CartService.instance.breakdown.total)}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQRCodeView() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(Icons.qr_code_2, size: 150, color: Colors.black87),
              const SizedBox(height: 10),
              Text('Scan with your ${_selectedMethod.label} app', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCardForm() {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: 'Card Number',
            hintText: '0000 0000 0000 0000',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: const Icon(Icons.credit_card),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Expiry (MM/YY)',
                  hintText: '12/25',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'CVV',
                  hintText: '123',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                obscureText: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _finalizeOrder() async {
    setState(() => _isProcessing = true);

    final cart = CartService.instance;
    final total = cart.breakdown.total;

    final result = await PaymentService.instance.pay(_selectedMethod, total);

    if (!mounted) return;

    if (result.success) {
      // PASSED THE SELECTED ADDRESS HERE
      final order = OrderService.instance.createOrder(_selectedMethod, _selectedAddress);
      cart.clear();
      setState(() => _isProcessing = false);
      _showSuccessBottomSheet(context, order);
    } else {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.errorMessage ?? 'Payment failed'), backgroundColor: Colors.red),
      );
    }
  }

  void _showSuccessBottomSheet(BuildContext context, Order order) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: green.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(Icons.check_circle, color: green, size: 60),
              ),
              const SizedBox(height: 24),
              const Text('Order Confirmed!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Order ID: ${order.id}', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
              const SizedBox(height: 16),
              Text(
                order.deliveryOption == DeliveryOption.pickup
                    ? 'Please show this ID at the seller location to collect your items.'
                    : 'We will notify you when your items are on the way.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Back to Home', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        title: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListenableBuilder(
        listenable: CartService.instance,
        builder: (context, child) {
          final cart = CartService.instance;
          final breakdown = cart.breakdown;
          final isPickup = cart.deliveryOption == DeliveryOption.pickup;

          // Check if pay button should be disabled
          final bool isAddressMissing = !isPickup && _selectedAddress == null;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Order Items
                      const Text('Order items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      ...cart.items.map((item) => _buildCompactItem(item)),

                      const SizedBox(height: 24),

                      // 2. Delivery Method
                      const Text('Delivery method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      _buildDeliveryToggle(),

                      const SizedBox(height: 24),

                      // 3. Address Section (Only for Delivery)
                      if (!isPickup) ...[
                        _DeliveryAddressSection(
                          selectedAddress: _selectedAddress,
                          onAddressSelected: (address) => setState(() => _selectedAddress = address),
                        ),
                        const SizedBox(height: 24),
                      ] else ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                          child: const Text('Pickup from seller - no address needed', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // 4. Payment Method OR Pickup Banner
                      if (isPickup) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: green.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.storefront, color: green, size: 30),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Pay at Counter', style: TextStyle(fontWeight: FontWeight.bold, color: green, fontSize: 15)),
                                    const SizedBox(height: 4),
                                    Text('You will pay directly when you pick up your items.', style: TextStyle(color: Colors.black87, fontSize: 12)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else ...[
                        const Text('Payment method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 12),
                        ...PaymentMethod.values.map((method) => PaymentMethodTile(
                          method: method,
                          isSelected: _selectedMethod == method,
                          onTap: () => setState(() => _selectedMethod = method),
                        )),
                      ],

                      const SizedBox(height: 24),

                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total to pay', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text(_formatMoney(breakdown.total), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: green)),
                        ],
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              // Main Action Button
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
                child: SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      // DISABLE IF NO ADDRESS IS SELECTED FOR DELIVERY
                      onPressed: (_isProcessing || isAddressMissing) ? null : _processPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: green.withOpacity(0.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: _isProcessing
                          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : Text(
                        isAddressMissing
                            ? 'Add a delivery address'
                            : isPickup
                            ? 'Confirm Pickup Order'
                            : _selectedMethod == PaymentMethod.cashOnDelivery
                            ? 'Place Order (Pay Later)'
                            : 'Continue to Pay ${_formatMoney(breakdown.total)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCompactItem(CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            height: 50, width: 50,
            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(8)),
            child: Icon(Icons.checkroom, color: Colors.grey.shade400),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600))),
          Text(_formatMoney(item.price), style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDeliveryToggle() {
    final current = CartService.instance.deliveryOption;
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => CartService.instance.setDeliveryOption(DeliveryOption.delivery),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: current == DeliveryOption.delivery ? green.withOpacity(0.1) : Colors.white,
                border: Border.all(color: current == DeliveryOption.delivery ? green : Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Standard Delivery (NPR 120)', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () => CartService.instance.setDeliveryOption(DeliveryOption.pickup),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: current == DeliveryOption.pickup ? green.withOpacity(0.1) : Colors.white,
                border: Border.all(color: current == DeliveryOption.pickup ? green : Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Pickup (Free)', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 5. DELIVERY ADDRESS SECTION WIDGET
// ==========================================

class _DeliveryAddressSection extends StatelessWidget {
  final Address? selectedAddress;
  final Function(Address) onAddressSelected;

  const _DeliveryAddressSection({required this.selectedAddress, required this.onAddressSelected});

  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xFF15583F);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Delivery address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Ship to', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  TextButton(
                    onPressed: () async {
                      final result = await Navigator.push<Address>(
                          context, MaterialPageRoute(builder: (_) => const AddressBookPage(selectMode: true))
                      );
                      if (result != null) onAddressSelected(result);
                    },
                    child: Text(AddressService.instance.addresses.isEmpty ? 'Add' : 'Change', style: TextStyle(color: green, fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (selectedAddress == null)
                Text('Add a delivery address', style: TextStyle(color: Colors.red.shade400, fontSize: 13))
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(selectedAddress!.fullName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(selectedAddress!.phone, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(selectedAddress!.oneLine, style: TextStyle(color: Colors.grey.shade800, fontSize: 13)),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}