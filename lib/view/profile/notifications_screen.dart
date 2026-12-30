import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/view/home/home_page.dart';
import 'package:feri_thrift/view/profile/notification_settings_page.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'title': '🎉 Price Drop Alert!',
      'body': '"Vintage Denim Jacket" is now NPR 3,850 (15% off).',
      'time': '15 mins ago',
      'isUnread': true,
      'icon': Icons.local_offer,
    },
    {
      'title': '📦 Order Dispatched',
      'body': 'Your pre-loved order #FT-4821 is on its way via Express Delivery.',
      'time': '2 hours ago',
      'isUnread': true,
      'icon': Icons.local_shipping,
    },
    {
      'title': '🌟 New Arrival from Retro Nepal',
      'body': 'Retro Nepal added 5 new vintage items to their collection.',
      'time': 'Yesterday',
      'isUnread': false,
      'icon': Icons.store,
    },
    {
      'title': '🔒 Security Alert',
      'body': 'Successful login detected from Kathmandu, Nepal.',
      'time': '3 days ago',
      'isUnread': false,
      'icon': Icons.security,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            }
          },
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            tooltip: 'Notification Settings',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationSettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          final bool isUnread = item['isUnread'] as bool;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isUnread ? Colors.white : AppColors.field,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUnread ? AppColors.primaryLight.withOpacity(0.5) : Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primaryLight.withOpacity(0.1),
                  child: Icon(
                    item['icon'] as IconData,
                    color: AppColors.primaryLight,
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
                          Expanded(
                            child: Text(
                              item['title'] as String,
                              style: TextStyle(
                                fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Text(
                            item['time'] as String,
                            style: const TextStyle(fontSize: 11, color: AppColors.muted),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item['body'] as String,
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
