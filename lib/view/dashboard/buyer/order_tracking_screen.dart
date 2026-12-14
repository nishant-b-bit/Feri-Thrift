import 'package:flutter/material.dart';
import '../../../widgets/feri_widgets.dart';

const Color _darkGreen = FeriColors.primary;
const Color _background = FeriColors.background;
const Color _border = FeriColors.cardColor;

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int selectedTab = 0;

  final List<Map<String, dynamic>> orders = [
    {
      'id': 'FR-2026-0148',
      'name': 'Vintage Denim Jacket',
      'seller': '@aarav_vintage',
      'price': '3,800',
      'date': '08 Dec 2026',
      'eta': '10 Dec 2026',
      'status': 'On the way',
      'progress': 3,
      'image': 'assets/images/products/jacket1.jpg',
      'active': true,
      'location': 'Lalitpur Distribution Center',
    },
    {
      'id': 'FR-2026-0132',
      'name': '90s Knitted Wool Sweater',
      'seller': '@maya_threads',
      'price': '1,950',
      'date': '05 Dec 2026',
      'eta': '07 Dec 2026',
      'status': 'Delivered',
      'progress': 4,
      'image': 'assets/images/products/sweater1.jpg',
      'active': false,
      'location': 'Delivered to your address',
    },
    {
      'id': 'FR-2026-0126',
      'name': 'Corduroy Sherpa Jacket',
      'seller': '@pokhara_thrift',
      'price': '2,400',
      'date': '02 Dec 2026',
      'eta': '04 Dec 2026',
      'status': 'Delivered',
      'progress': 4,
      'image': 'assets/images/products/jacket2.jpg',
      'active': false,
      'location': 'Delivered to your address',
    },
  ];

  List<Map<String, dynamic>> get visibleOrders => orders
      .where((order) => selectedTab == 0
      ? order['active'] == true
      : order['active'] == false)
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _topBar(context),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Order Tracking',
                                style: TextStyle(
                                  fontSize: 29,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 10),
                              _countBadge('${orders.length} orders'),
                            ],
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'Every good find deserves a happy arrival.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 22),
                          _tabSelector(),
                        ],
                      ),
                    ),
                  ),
                  if (visibleOrders.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text('No orders to show yet.'),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _orderCard(visibleOrders[index]),
                          ),
                          childCount: visibleOrders.length,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 8),
      child: Row(
        children: [
          const Text(
            'Feri',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),
          const SizedBox(width: 10),
          const Text('•'),
          const SizedBox(width: 10),
          const Text(
            'My orders',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => _showMessage(context, 'No new notifications'),
            icon: const Icon(Icons.notifications_none),
          ),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE5E8DB),
            child: Icon(Icons.person_outline, color: _darkGreen),
          ),
        ],
      ),
    );
  }

  Widget _countBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFECEBD9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _tabSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EAE3),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          _tabButton('Active orders', 0),
          _tabButton('Completed', 1),
        ],
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    final bool selected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? _darkGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _orderCard(Map<String, dynamic> order) {
    final bool active = order['active'] == true;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'ORDER ${order['id']}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .5,
                  ),
                ),
                const Spacer(),
                _statusPill(order['status'], active),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    order['image'],
                    width: 88,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 88,
                      height: 100,
                      color: const Color(0xFFE9E8DE),
                      child: const Icon(Icons.checkroom_outlined, size: 34),
                    ),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order['name'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Sold by ${order['seller']}',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 9),
                      Text(
                        'NPR ${order['price']}',
                        style: const TextStyle(
                          color: _darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Ordered ${order['date']}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(height: 1, color: _border),
            const SizedBox(height: 13),
            Row(
              children: [
                Icon(
                  active ? Icons.local_shipping_outlined : Icons.check_circle,
                  color: _darkGreen,
                  size: 19,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    active
                        ? 'Estimated delivery: ${order['eta']}'
                        : 'Delivered on ${order['eta']}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            if (active) ...[
              const SizedBox(height: 8),
              Text(
                order['location'],
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 43,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderDetailsScreen(order: order),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: _darkGreen,
                  side: const BorderSide(color: _darkGreen),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      active ? 'Track order' : 'View order details',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 7),
                    const Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusPill(String status, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFE5F0E8) : const Color(0xFFECEBD9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: active ? _darkGreen : Colors.black87,
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class OrderDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderDetailsScreen({super.key, required this.order});

  static const List<Map<String, String>> _steps = [
    {
      'title': 'Order placed',
      'description': 'Your order has been confirmed.',
      'date': '08 Dec · 10:30 AM',
    },
    {
      'title': 'Order confirmed',
      'description': 'The seller is preparing your item.',
      'date': '08 Dec · 11:15 AM',
    },
    {
      'title': 'On the way',
      'description': 'Your parcel is moving towards you.',
      'date': '09 Dec · 09:00 AM',
    },
    {
      'title': 'Out for delivery',
      'description': 'Your parcel is with the delivery partner.',
      'date': 'Upcoming',
    },
    {
      'title': 'Delivered',
      'description': 'Your thrift find has arrived!',
      'date': 'Upcoming',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final int progress = order['progress'] as int;
    final bool delivered = order['active'] == false;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _darkGreen),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Track your order',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: _darkGreen,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR PARCEL IS',
                  style: TextStyle(
                    color: Color(0xFFB8EAD0),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  delivered ? 'Delivered successfully!' : 'On its way to you',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  delivered
                      ? 'We hope you love your new-to-you find.'
                      : 'Estimated arrival: ${order['eta']}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 17),
                Row(
                  children: [
                    const Icon(Icons.receipt_long_outlined,
                        color: Color(0xFFB8EAD0), size: 17),
                    const SizedBox(width: 7),
                    Text(
                      'Order ${order['id']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Delivery progress',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: List.generate(_steps.length, (index) {
                final bool completed = index < progress;
                final bool current = index == progress - 1 && !delivered;
                return _timelineStep(
                  title: _steps[index]['title']!,
                  description: _steps[index]['description']!,
                  date: delivered && index == 4
                      ? '07 Dec · 02:20 PM'
                      : _steps[index]['date']!,
                  completed: completed || (delivered && index == 4),
                  current: current,
                  isLast: index == _steps.length - 1,
                );
              }),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Order information',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _infoCard(Icons.person_outline, 'Seller', order['seller']),
          _infoCard(Icons.calendar_today_outlined, 'Order date', order['date']),
          _infoCard(Icons.payments_outlined, 'Total amount', 'NPR ${order['price']}'),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Support chat is a UI demo for now.'),
                ),
              );
            },
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Contact support'),
            style: OutlinedButton.styleFrom(
              foregroundColor: _darkGreen,
              side: const BorderSide(color: _darkGreen),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineStep({
    required String title,
    required String description,
    required String date,
    required bool completed,
    required bool current,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 27,
            child: Column(
              children: [
                Container(
                  width: 23,
                  height: 23,
                  decoration: BoxDecoration(
                    color: completed ? _darkGreen : const Color(0xFFE9EAE3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    completed ? Icons.check : Icons.circle_outlined,
                    size: 14,
                    color: completed ? Colors.white : Colors.grey,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: completed
                          ? _darkGreen
                          : const Color(0xFFE2E4DC),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: completed ? _darkGreen : Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      if (current)
                        const Text(
                          'CURRENT',
                          style: TextStyle(
                            color: _darkGreen,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      color: Colors.black38,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          Icon(icon, color: _darkGreen, size: 19),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
