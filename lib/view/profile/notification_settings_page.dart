import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../repository/notification_preferences_repository.dart';
import '../../viewmodel/notification_view_model.dart';
import '../../widgets/notification_permission_banner.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  Future<void> _toggle(NotificationCategory category, bool value) async {
    try {
      await NotificationViewModel.instance.setEnabled(category, value);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't save your preference. Please try again.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controllableCategories = [
      NotificationCategory.messages,
      NotificationCategory.offers,
      NotificationCategory.orders,
      NotificationCategory.promotions,
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Notification settings', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListenableBuilder(
        listenable: NotificationViewModel.instance,
        builder: (context, child) {
          final vm = NotificationViewModel.instance;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NotificationPermissionBanner(),
                Text(
                  'Choose which notifications you want to receive.',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
                const SizedBox(height: 24),
                const Text('Notifications you can control', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      for (int i = 0; i < controllableCategories.length; i++) ...[
                        _buildCategoryTile(controllableCategories[i], vm, isLocked: false),
                        if (i < controllableCategories.length - 1)
                          Divider(height: 1, color: Colors.grey.shade100, indent: 60),
                      ]
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Always on', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      _buildCategoryTile(NotificationCategory.security, vm, isLocked: true),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(60, 0, 20, 16),
                        child: Text(
                          "Required for your account's safety and cannot be turned off.",
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
                if (kDebugMode) ...[
                  const SizedBox(height: 40),
                  const Divider(),
                  const SizedBox(height: 10),
                  Text('SIMULATE INCOMING PUSH', style: TextStyle(color: Colors.grey.shade500, fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('New message'),
                        onPressed: () => NotificationViewModel.instance.simulateNotification({
                          'type': 'chat', 'id': '101', 'title': 'Aarav sent you a message', 'body': 'Is the jacket still available?'
                        }),
                      ),
                      ActionChip(
                        label: const Text('New offer'),
                        onPressed: () => NotificationViewModel.instance.simulateNotification({
                          'type': 'offer', 'id': '55', 'title': 'New Offer', 'body': 'Maya offered NPR 3,000 for your item.'
                        }),
                      ),
                      ActionChip(
                        label: const Text('Order shipped'),
                        onPressed: () => NotificationViewModel.instance.simulateNotification({
                          'type': 'order', 'id': 'FT-123456', 'title': 'Order Shipped', 'body': 'Your order FT-123456 is on the way.'
                        }),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryTile(NotificationCategory category, NotificationViewModel vm, {required bool isLocked}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Icon(category.icon, color: AppColors.primaryGreen),
      title: Text(category.label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(category.description, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
      ),
      trailing: Switch(
        value: isLocked ? true : vm.isEnabled(category),
        activeTrackColor: AppColors.primaryGreen,
        onChanged: isLocked ? null : (val) => _toggle(category, val),
      ),
    );
  }
}
