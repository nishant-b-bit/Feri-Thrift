import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/constants/app_image.dart';
import 'package:feri_thrift/widgets/app_button.dart';
import 'package:feri_thrift/widgets/app_card.dart';
import 'package:feri_thrift/widgets/app_item_image.dart';
import 'package:feri_thrift/widgets/currency_formatter.dart';
import 'package:feri_thrift/widgets/status_chip.dart';

// --------------------------------------------------
// 1. PAYMENT METHOD ENUM
// --------------------------------------------------

enum PaymentMethodOption {
  eSewa,
  khalti,
  cashOnDelivery,
}

// --------------------------------------------------
// 2. PAYMENT CHECKOUT SCREEN (SELECTION)
// --------------------------------------------------

class PaymentCheckoutScreen extends StatefulWidget {
  final String orderId;
  final String itemName;
  final String sellerName;
  final String imagePath;
  final double itemPrice;
  final double deliveryFee;
  final double serviceFee;

  const PaymentCheckoutScreen({
    super.key,
    this.orderId = 'TF-20481',
    this.itemName = 'Vintage Denim Jacket',
    this.sellerName = 'Anita Shrestha',
    this.imagePath = AppImage.vintageDenim,
    this.itemPrice = 2400.0,
    this.deliveryFee = 150.0,
    this.serviceFee = 60.0,
  });

  double get totalAmount => itemPrice + deliveryFee + serviceFee;

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  PaymentMethodOption _selectedOption = PaymentMethodOption.eSewa;

  String get _paymentMethodLabel {
    switch (_selectedOption) {
      case PaymentMethodOption.eSewa:
        return 'eSewa Mobile Wallet';
      case PaymentMethodOption.khalti:
        return 'Khalti Digital Wallet';
      case PaymentMethodOption.cashOnDelivery:
        return 'Cash on Delivery (COD)';
    }
  }

  void _processPayment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentSuccessScreen(
          orderId: widget.orderId,
          itemName: widget.itemName,
          sellerName: widget.sellerName,
          imagePath: widget.imagePath,
          amount: widget.totalAmount,
          paymentMethod: _paymentMethodLabel,
          isCod: _selectedOption == PaymentMethodOption.cashOnDelivery,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Select Payment Method',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ORDER SUMMARY CARD
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        AppItemImage(
                          imagePath: widget.imagePath,
                          width: 64,
                          height: 64,
                          borderRadius: 10,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.itemName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Seller: ${widget.sellerName}',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Order ID: ${widget.orderId}',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _summaryRow('Item Price', CurrencyFormatter.formatNpr(widget.itemPrice)),
                    const SizedBox(height: 6),
                    _summaryRow('Delivery Fee', CurrencyFormatter.formatNpr(widget.deliveryFee)),
                    const SizedBox(height: 6),
                    _summaryRow('Escrow Fee', CurrencyFormatter.formatNpr(widget.serviceFee)),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Payable',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          CurrencyFormatter.formatNpr(widget.totalAmount),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // CATEGORY 1: ONLINE WALLET PAYMENTS
              const Text(
                '1. ONLINE WALLET PAYMENT',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(height: 10),

              _buildPaymentOptionTile(
                option: PaymentMethodOption.eSewa,
                title: 'eSewa Wallet',
                subtitle: 'Instant digital wallet payment',
                badgeText: 'Instant',
                badgeColor: const Color(0xFF60BB46),
                iconWidget: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF60BB46).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    color: Color(0xFF60BB46),
                    size: 22,
                  ),
                ),
              ),

              _buildPaymentOptionTile(
                option: PaymentMethodOption.khalti,
                title: 'Khalti Wallet',
                subtitle: 'Pay via Khalti account or mobile banking',
                badgeText: 'Instant',
                badgeColor: const Color(0xFF5C2D91),
                iconWidget: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5C2D91).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: Color(0xFF5C2D91),
                    size: 22,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // CATEGORY 2: CASH ON DELIVERY (COD)
              const Text(
                '2. CASH ON DELIVERY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(height: 10),

              _buildPaymentOptionTile(
                option: PaymentMethodOption.cashOnDelivery,
                title: 'Cash on Delivery (COD)',
                subtitle: 'Pay cash to the courier when item arrives at your door',
                badgeText: 'Pay on Arrival',
                badgeColor: AppColors.accent,
                iconWidget: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.local_shipping_outlined,
                    color: AppColors.accent,
                    size: 22,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // INFORMATIONAL FOOTER
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.shield_outlined, color: AppColors.primary, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _selectedOption == PaymentMethodOption.cashOnDelivery
                            ? 'COD Protection: Verify your package upon delivery before completing payment to the courier rider.'
                            : 'Escrow Protected: Your payment is held safely until you receive and confirm your item.',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ACTION BUTTON
              AppPrimaryButton(
                label: _selectedOption == PaymentMethodOption.cashOnDelivery
                    ? 'Confirm COD Order (${CurrencyFormatter.formatNpr(widget.totalAmount)})'
                    : 'Pay ${CurrencyFormatter.formatNpr(widget.totalAmount)} with ${_selectedOption == PaymentMethodOption.eSewa ? 'eSewa' : 'Khalti'}',
                icon: _selectedOption == PaymentMethodOption.cashOnDelivery
                    ? Icons.check_circle_outline
                    : Icons.payment_outlined,
                onPressed: _processPayment,
                height: 52,
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOptionTile({
    required PaymentMethodOption option,
    required String title,
    required String subtitle,
    required String badgeText,
    required Color badgeColor,
    required Widget iconWidget,
  }) {
    final isSelected = _selectedOption == option;

    return AppCard(
      onTap: () => setState(() => _selectedOption = option),
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 10),
      borderColor: isSelected ? AppColors.primary : AppColors.chip.withValues(alpha: 0.4),
      backgroundColor: isSelected ? AppColors.primary.withValues(alpha: 0.04) : AppColors.card,
      child: Row(
        children: [
          Radio<PaymentMethodOption>(
            value: option,
            groupValue: _selectedOption,
            activeColor: AppColors.primary,
            onChanged: (val) {
              if (val != null) setState(() => _selectedOption = val);
            },
          ),
          const SizedBox(width: 4),
          iconWidget,
          const SizedBox(width: 12),
          Expanded(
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
                        color: isSelected ? AppColors.primary : Colors.black87,
                      ),
                    ),
                    StatusChip(
                      label: badgeText,
                      backgroundColor: badgeColor.withValues(alpha: 0.15),
                      textColor: badgeColor,
                      fontSize: 10,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.muted, fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ],
    );
  }
}

// --------------------------------------------------
// 3. PAYMENT SUCCESS SCREEN
// --------------------------------------------------

class PaymentSuccessScreen extends StatelessWidget {
  final String orderId;
  final String itemName;
  final String sellerName;
  final String imagePath;
  final double amount;
  final String paymentMethod;
  final bool isCod;
  final VoidCallback? onTrackOrder;
  final VoidCallback? onContinueShopping;

  const PaymentSuccessScreen({
    super.key,
    required this.orderId,
    required this.itemName,
    required this.sellerName,
    this.imagePath = AppImage.vintageDenim,
    required this.amount,
    this.paymentMethod = 'eSewa Mobile Wallet',
    this.isCod = false,
    this.onTrackOrder,
    this.onContinueShopping,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          isCod ? 'Order Confirmed' : 'Payment Successful',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // SUCCESS / CONFIRMATION ICON
              Container(
                width: 105,
                height: 105,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCod
                      ? AppColors.accent.withValues(alpha: 0.15)
                      : AppColors.primary.withValues(alpha: 0.10),
                ),
                child: Icon(
                  isCod ? Icons.inventory_2_outlined : Icons.check_circle_rounded,
                  size: 72,
                  color: isCod ? AppColors.accent : AppColors.primary,
                ),
              ),

              const SizedBox(height: 24),

              Text(
                isCod ? 'Order Placed (COD)!' : 'Payment Successful!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                isCod
                    ? 'Thank you! Your Cash on Delivery order has been placed. Please keep exact cash ready upon delivery.'
                    : 'Thank you for your payment! Your order has been placed successfully.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.muted,
                ),
              ),

              const SizedBox(height: 28),

              // ORDER CARD
              AppCard(
                padding: const EdgeInsets.all(18),
                borderRadius: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        AppItemImage(
                          imagePath: imagePath,
                          width: 76,
                          height: 76,
                          borderRadius: 14,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                itemName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Seller: $sellerName',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Order ID: $orderId',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // PAYMENT DETAILS CARD
              AppCard(
                padding: const EdgeInsets.all(18),
                borderRadius: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Payment Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _detailRow('Payment Method', paymentMethod),
                    const SizedBox(height: 12),
                    _detailRow(
                      'Payment Status',
                      isCod ? 'Pending (Pay on Delivery)' : 'Paid',
                      highlight: true,
                    ),
                    const SizedBox(height: 12),
                    _detailRow(
                      'Total Amount',
                      CurrencyFormatter.formatNpr(amount),
                      highlight: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // NEXT STEPS / TRACKING
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.local_shipping_outlined,
                          color: AppColors.primary,
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "What's next?",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      isCod
                          ? 'Your seller will prepare and dispatch your item. When the courier arrives, inspect your item and pay ${CurrencyFormatter.formatNpr(amount)} in cash.'
                          : 'Your seller will prepare and dispatch your order. Check your order tracking for live delivery updates.',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              AppPrimaryButton(
                label: 'Track My Order',
                icon: Icons.local_shipping_outlined,
                onPressed: onTrackOrder ??
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Navigating to order tracking...'),
                        ),
                      );
                    },
                height: 54,
                borderRadius: 16,
              ),

              const SizedBox(height: 10),

              AppOutlinedButton(
                label: 'Continue Shopping',
                onPressed: onContinueShopping ?? () => Navigator.pop(context),
                height: 52,
                borderRadius: 16,
              ),

              const SizedBox(height: 20),

              const Text(
                'Thank you for shopping with Thrift Feri!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(
    String label,
    String value, {
    bool highlight = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: highlight ? AppColors.primary : AppColors.muted,
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
