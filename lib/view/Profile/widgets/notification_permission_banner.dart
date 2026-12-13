import 'package:flutter/material.dart';
import '../../../services/notification_service.dart';

class NotificationPermissionBanner extends StatelessWidget {
  const NotificationPermissionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PermissionState>(
      valueListenable: NotificationService.instance.permissionState,
      builder: (context, state, child) {
        if (state == PermissionState.granted) return const SizedBox.shrink();

        final isPermanent = state == PermissionState.permanentlyDenied;

        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade200),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.notifications_off_outlined, color: Colors.amber.shade900),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPermanent
                          ? 'Notifications are blocked. Open Settings > Apps > Feri Thrift > Notifications and turn them on.'
                          : 'Notifications are off. Turn them on to hear about messages, offers and order updates.',
                      style: TextStyle(color: Colors.amber.shade900, fontSize: 12, height: 1.4),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {
                        if (isPermanent) {
                          NotificationService.instance.openSystemSettings();
                        } else {
                          NotificationService.instance.requestPermission();
                        }
                      },
                      child: Text(
                        isPermanent ? 'Open settings' : 'Allow',
                        style: TextStyle(color: Colors.amber.shade900, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}