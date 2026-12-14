import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class SaleNotificationScreen extends StatelessWidget {
  const SaleNotificationScreen({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'title': '🎉 Item Sold! #FT-9821',
      'body': 'Your "90s Vintage Leather Biker Jacket" was purchased for \$145.00 by Alex Mercer. Funds held in Escrow.',
      'time': '10 min ago',
      'isUnread': true,
      'type': 'sale',
    },
    {
      'title': '💬 New Offer Received',
      'body': 'Samantha Reed offered \$50.00 on "Retro Oversized Knit Sweater". (Listed price: \$58.00)',
      'time': '1 hour ago',
      'isUnread': true,
      'type': 'offer',
    },
    {
      'title': '✅ Funds Released',
      'body': '\$110.00 for order #FT-9780 has been released from Escrow to your balance.',
      'time': 'Yesterday',
      'isUnread': false,
      'type': 'payout',
    },
    {
      'title': '📦 Package Delivered',
      'body': 'Order #FT-9780 was marked delivered by USPS carrier.',
      'time': '2 days ago',
      'isUnread': false,
      'type': 'shipping',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Seller Notifications',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: item['isUnread'] ? AppColors.card : AppColors.card.withOpacity(0.7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: item['isUnread'] ? AppColors.accent : AppColors.chip.withOpacity(0.4),
                width: item['isUnread'] ? 1.5 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.chip.withOpacity(0.5),
                  child: Icon(
                    item['type'] == 'sale'
                        ? Icons.point_of_sale
                        : item['type'] == 'offer'
                            ? Icons.local_offer
                            : item['type'] == 'payout'
                                ? Icons.account_balance_wallet
                                : Icons.local_shipping,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item['title'],
                            style: TextStyle(
                              fontWeight: item['isUnread'] ? FontWeight.bold : FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            item['time'],
                            style: const TextStyle(fontSize: 11, color: AppColors.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['body'],
                        style: const TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
