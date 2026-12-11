import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/view/Dashboard/seller/Earnings/earnings_screen.dart';
import 'package:feri_thrift/view/Dashboard/seller/Order/seller_orders_screen.dart';
import 'package:feri_thrift/view/Dashboard/seller/Order/shipping_details_screen.dart';

// --------------------------------------------------
// MODEL
// --------------------------------------------------

enum EscrowStatus {
  held,
  shipped,
  released,
}

class SellerEscrowOrder {
  final String orderId;
  final String itemName;
  final String buyerName;
  final double amount;
  final String date;
  final String imagePath;
  EscrowStatus status;

  SellerEscrowOrder({
    required this.orderId,
    required this.itemName,
    required this.buyerName,
    required this.amount,
    required this.date,
    required this.imagePath,
    required this.status,
  });
}

// --------------------------------------------------
// SELLER ESCROW SCREEN
// --------------------------------------------------

class SellerEscrowScreen extends StatefulWidget {
  const SellerEscrowScreen({super.key});

  @override
  State<SellerEscrowScreen> createState() => _SellerEscrowScreenState();
}

class _SellerEscrowScreenState extends State<SellerEscrowScreen> {
  int _selectedTab = 0;

  final List<String> _tabs = [
    'All',
    'Held',
    'Shipped',
    'Released',
  ];

  final List<SellerEscrowOrder> _orders = [
    SellerEscrowOrder(
      orderId: 'FT-1042',
      itemName: 'Vintage Denim Jacket',
      buyerName: 'Pemba Sherpa',
      amount: 2200,
      date: '02 Dec 2026',
      imagePath: 'assets/images/vintage.png',
      status: EscrowStatus.held,
    ),
    SellerEscrowOrder(
      orderId: 'FT-1039',
      itemName: 'Wool Hand-knit Sweater',
      buyerName: 'Salina Shrestha',
      amount: 1500,
      date: '29 Nov 2026',
      imagePath: 'assets/images/sweater.png',
      status: EscrowStatus.shipped,
    ),
    SellerEscrowOrder(
      orderId: 'FT-1031',
      itemName: 'Leather Boots (Size 42)',
      buyerName: 'Nisip Suwal',
      amount: 3400,
      date: '24 Nov 2026',
      imagePath: 'assets/images/leather.png',
      status: EscrowStatus.released,
    ),
    SellerEscrowOrder(
      orderId: 'FT-1027',
      itemName: 'Retro Sunglasses',
      buyerName: 'Chinu Shrestha',
      amount: 800,
      date: '20 Nov 2026',
      imagePath: 'assets/images/retro.png',
      status: EscrowStatus.released,
    ),
    SellerEscrowOrder(
      orderId: 'FT-1045',
      itemName: 'Floral Summer Dress',
      buyerName: 'Biraj Theng',
      amount: 1800,
      date: '03 Dec 2026',
      imagePath: 'assets/images/floral.png',
      status: EscrowStatus.held,
    ),
  ];

  // --------------------------------------------------
  // FILTER ORDERS
  // --------------------------------------------------

  List<SellerEscrowOrder> get _filteredOrders {
    if (_selectedTab == 0) {
      return _orders;
    }

    final selectedStatus = EscrowStatus.values[_selectedTab - 1];

    return _orders.where((order) => order.status == selectedStatus).toList();
  }

  // --------------------------------------------------
  // STATUS DETAILS
  // --------------------------------------------------

  String _statusText(EscrowStatus status) {
    switch (status) {
      case EscrowStatus.held:
        return 'Payment Held';
      case EscrowStatus.shipped:
        return 'Shipped';
      case EscrowStatus.released:
        return 'Payment Released';
    }
  }

  Color _statusColor(EscrowStatus status) {
    switch (status) {
      case EscrowStatus.held:
        return Colors.orange;
      case EscrowStatus.shipped:
        return Colors.blue;
      case EscrowStatus.released:
        return Colors.green;
    }
  }

  // --------------------------------------------------
  // MAIN UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final escrowBalance = _orders
        .where((order) => order.status != EscrowStatus.released)
        .fold<double>(0, (total, order) => total + order.amount);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'My Escrow Orders',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance_wallet_outlined,
                color: AppColors.primary),
            tooltip: 'View Earnings & Bank',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EarningsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.local_shipping_outlined,
                color: AppColors.primary),
            tooltip: 'All Seller Orders',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const SellerOrdersScreen()),
              );
            },
          ),
        ],
        iconTheme: const IconThemeData(
          color: AppColors.primary,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // HEADER SUMMARY
            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const EarningsScreen()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Escrow Balance',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios,
                              size: 14, color: Colors.white70),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'NPR ${escrowBalance.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your payments are securely held until buyers confirm receipt. Tap to view payout wallet.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // FILTER TABS
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _tabs.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedTab == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTab = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.card,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Text(
                        _tabs[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ORDER LIST
            Expanded(
              child: _filteredOrders.isEmpty
                  ? const Center(
                      child: Text(
                        'No orders found.',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 15,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = _filteredOrders[index];
                        return _buildOrderCard(order);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // ORDER CARD
  // --------------------------------------------------

  Widget _buildOrderCard(SellerEscrowOrder order) {
    final statusColor = _statusColor(order.status);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ShippingDetailsScreen(
              orderId: order.orderId,
              buyerName: order.buyerName,
              buyerCity: 'Kathmandu',
              itemName: order.itemName,
              amount: order.amount,
              imagePath: order.imagePath,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            // IMAGE AND ITEM DETAILS
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    order.imagePath,
                    width: 85,
                    height: 95,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 85,
                        height: 95,
                        color: AppColors.field,
                        child: const Icon(
                          Icons.checkroom_rounded,
                          color: AppColors.primary,
                          size: 35,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.itemName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Order ID: ${order.orderId}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Buyer: ${order.buyerName}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        order.date,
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

            const SizedBox(height: 15),

            Divider(
              color: AppColors.muted.withValues(alpha: 0.2),
            ),

            const SizedBox(height: 10),

            // AMOUNT AND STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Amount',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'NPR ${order.amount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _statusText(order.status),
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // ACTION BUTTON
            if (order.status == EscrowStatus.held)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShippingDetailsScreen(
                          orderId: order.orderId,
                          buyerName: order.buyerName,
                          buyerCity: 'Kathmandu',
                          itemName: order.itemName,
                          amount: order.amount,
                          imagePath: order.imagePath,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Ship Order & Enter Tracking',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShippingDetailsScreen(
                          orderId: order.orderId,
                          buyerName: order.buyerName,
                          buyerCity: 'Kathmandu',
                          itemName: order.itemName,
                          amount: order.amount,
                          imagePath: order.imagePath,
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    order.status == EscrowStatus.shipped
                        ? 'View Tracking Details'
                        : 'View Completed Order Receipt',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
