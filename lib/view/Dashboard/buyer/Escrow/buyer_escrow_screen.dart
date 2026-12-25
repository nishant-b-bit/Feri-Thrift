
import 'package:flutter/material.dart';
import '/constants/colors.dart';

// --------------------------------------------------
// 1. ESCROW STATUS
// --------------------------------------------------

enum EscrowStatus {
  paid,
  held,
  shipped,
  delivered,
  released,
}

// --------------------------------------------------
// 2. ESCROW ORDER MODEL
// --------------------------------------------------

class EscrowOrder {
  final String orderId;
  final String itemName;
  final String sellerName;
  final String size;
  final String condition;
  final String imagePath;

  final double itemPrice;
  final double deliveryFee;
  final double serviceFee;

  final EscrowStatus status;
  final String autoReleaseIn;

  const EscrowOrder({
    required this.orderId,
    required this.itemName,
    required this.sellerName,
    required this.size,
    required this.condition,
    required this.imagePath,
    required this.itemPrice,
    required this.deliveryFee,
    required this.serviceFee,
    required this.status,
    required this.autoReleaseIn,
  });

  double get total => itemPrice + deliveryFee + serviceFee;

  EscrowOrder copyWith({
    EscrowStatus? status,
    String? autoReleaseIn,
  }) {
    return EscrowOrder(
      orderId: orderId,
      itemName: itemName,
      sellerName: sellerName,
      size: size,
      condition: condition,
      imagePath: imagePath,
      itemPrice: itemPrice,
      deliveryFee: deliveryFee,
      serviceFee: serviceFee,
      status: status ?? this.status,
      autoReleaseIn: autoReleaseIn ?? this.autoReleaseIn,
    );
  }
}

// --------------------------------------------------
// 3. BUYER ESCROW SCREEN
// --------------------------------------------------

class BuyerEscrowScreen extends StatefulWidget {
  final EscrowOrder? order;

  const BuyerEscrowScreen({
    super.key,
    this.order,
  });

  @override
  State<BuyerEscrowScreen> createState() =>
      _BuyerEscrowScreenState();
}

class _BuyerEscrowScreenState extends State<BuyerEscrowScreen> {
  late EscrowOrder _order;

  // Demo order used when no order is passed to this screen.
  static const EscrowOrder _demo = EscrowOrder(
    orderId: 'TF-20481',
    itemName: 'Vintage Denim Jacket',
    sellerName: 'Anita Shrestha',
    size: 'M',
    condition: 'Like new',
    imagePath: 'assets/images/vinatge.png',
    itemPrice: 2400,
    deliveryFee: 150,
    serviceFee: 60,
    status: EscrowStatus.delivered,
    autoReleaseIn: '2 days 14 hrs',
  );

  @override
  void initState() {
    super.initState();
    _order = widget.order ?? _demo;
  }

  String _rs(double amount) {
    return 'Rs. ${amount.toStringAsFixed(0)}';
  }

  bool get _isReleased =>
      _order.status == EscrowStatus.released;

  // --------------------------------------------------
  // 4. CONFIRM RECEIPT
  // --------------------------------------------------

  Future<void> _confirmRelease() async {
    if (_order.status != EscrowStatus.delivered) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          title: const Text('Confirm item received?'),
          content: const Text(
            'Have you received the item and checked that '
                'it is as described?\n\n'
                'This is a frontend demo. No actual payment '
                'will be transferred.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Confirm receipt'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        _order = _order.copyWith(
          status: EscrowStatus.released,
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Receipt confirmed successfully! (Demo)',
          ),
        ),
      );
    }
  }

  // --------------------------------------------------
  // 5. REPORT A PROBLEM
  // --------------------------------------------------

  void _reportProblem() {
    final reasons = [
      'Item not as described',
      'Wrong size or item',
      'Damaged on arrival',
      'Item never arrived',
      'Other',
    ];

    String selectedReason = reasons.first;
    final descriptionController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                24,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Report a problem',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Select the problem with your order. '
                          'This demonstrates the reporting process.',
                      style: TextStyle(
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 18),

                    ...reasons.map((reason) {
                      return RadioListTile<String>(
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.primary,
                        title: Text(reason),
                        value: reason,
                        groupValue: selectedReason,
                        onChanged: (value) {
                          if (value != null) {
                            setSheetState(() {
                              selectedReason = value;
                            });
                          }
                        },
                      );
                    }),

                    const SizedBox(height: 12),

                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Describe the problem (optional)',
                        filled: true,
                        fillColor: AppColors.field,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(sheetContext);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Problem reported successfully! (Demo)',
                              ),
                            ),
                          );

                          descriptionController.dispose();
                        },
                        child: const Text('Submit report'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // --------------------------------------------------
  // 6. BUILD SCREEN
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'My Escrow',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroCard(),
              const SizedBox(height: 18),
              _buildItemCard(),
              const SizedBox(height: 18),
              _buildTimeline(),
              const SizedBox(height: 18),
              _buildPaymentBreakdown(),
              const SizedBox(height: 18),
              _buildProtectionNote(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // --------------------------------------------------
  // 7. HERO CARD
  // --------------------------------------------------

  Widget _buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.shield_outlined,
                color: Colors.white,
                size: 25,
              ),
              const SizedBox(width: 10),
              Text(
                _isReleased
                    ? 'Receipt confirmed'
                    : 'Payment protected',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            _rs(_order.total),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            _isReleased
                ? 'Order completed (Demo)'
                : 'Order amount in escrow (Demo)',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              'Order ID: ${_order.orderId}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // 8. ITEM CARD
  // --------------------------------------------------

  Widget _buildItemCard() {
    return _SectionCard(
      title: 'Order details',
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: _buildProductImage(),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _order.itemName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Seller: ${_order.sellerName}',
                  style: const TextStyle(
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Size: ${_order.size}',
                  style: const TextStyle(
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Condition: ${_order.condition}',
                  style: const TextStyle(
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _rs(_order.itemPrice),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    final path = _order.imagePath;

    return Image(
      width: 110,
      height: 125,
      fit: BoxFit.cover,
      image: path.startsWith('http')
          ? NetworkImage(path)
          : AssetImage(path) as ImageProvider,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 110,
          height: 125,
          color: AppColors.field,
          child: const Icon(
            Icons.checkroom,
            size: 42,
            color: AppColors.muted,
          ),
        );
      },
    );
  }

  // --------------------------------------------------
  // 9. ORDER TIMELINE
  // --------------------------------------------------

  Widget _buildTimeline() {
    final steps = [
      _StepData(
        title: 'Payment made',
        subtitle: 'Buyer payment recorded in this demo',
        completed: true,
      ),
      _StepData(
        title: 'Held in escrow',
        subtitle: 'Payment protection status (Demo)',
        completed: true,
      ),
      _StepData(
        title: 'Item shipped',
        subtitle: 'Seller has shipped the item',
        completed: true,
      ),
      _StepData(
        title: 'Delivered',
        subtitle: 'Item marked as delivered',
        completed: true,
      ),
      _StepData(
        title: 'Receipt confirmed',
        subtitle: _isReleased
            ? 'Buyer confirmed successful receipt'
            : 'Waiting for buyer confirmation',
        completed: _isReleased,
      ),
    ];

    return _SectionCard(
      title: 'Order timeline',
      child: Column(
        children: List.generate(steps.length, (index) {
          final step = steps[index];
          final isLast = index == steps.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Icon(
                    step.completed
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: step.completed
                        ? AppColors.primary
                        : AppColors.muted,
                    size: 22,
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 42,
                      color: AppColors.chip,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: step.completed
                              ? AppColors.primary
                              : AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  // --------------------------------------------------
  // 10. PAYMENT BREAKDOWN
  // --------------------------------------------------

  Widget _buildPaymentBreakdown() {
    return _SectionCard(
      title: 'Payment breakdown',
      child: Column(
        children: [
          _paymentRow(
            'Item price',
            _rs(_order.itemPrice),
          ),
          const SizedBox(height: 12),
          _paymentRow(
            'Delivery fee',
            _rs(_order.deliveryFee),
          ),
          const SizedBox(height: 12),
          _paymentRow(
            'Service fee',
            _rs(_order.serviceFee),
          ),
          const Divider(height: 25),
          _paymentRow(
            'Total amount',
            _rs(_order.total),
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _paymentRow(
      String label,
      String value, {
        bool isBold = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.muted,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            fontSize: isBold ? 16 : 14,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // 11. PROTECTION NOTE
  // --------------------------------------------------

  Widget _buildProtectionNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'This screen demonstrates the escrow process '
                  'for Thrift Feri. Real payment holding, payment '
                  'release, refunds, and dispute handling require '
                  'secure backend and payment gateway integration.',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // 12. BOTTOM ACTION BAR
  // --------------------------------------------------

  Widget _buildBottomBar() {
    final canConfirm =
        _order.status == EscrowStatus.delivered;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.card,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: canConfirm ? _confirmRelease : null,
                child: Text(
                  _isReleased
                      ? 'Receipt confirmed'
                      : canConfirm
                      ? 'Confirm item received'
                      : 'Waiting for delivery',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _isReleased ? null : _reportProblem,
              child: const Text(
                'Report a problem',
                style: TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// 13. TIMELINE DATA CLASS
// --------------------------------------------------

class _StepData {
  final String title;
  final String subtitle;
  final bool completed;

  const _StepData({
    required this.title,
    required this.subtitle,
    required this.completed,
  });
}

// --------------------------------------------------
// 14. REUSABLE SECTION CARD
// --------------------------------------------------

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
