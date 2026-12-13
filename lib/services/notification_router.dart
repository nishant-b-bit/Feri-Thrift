import 'package:flutter/material.dart';

enum NotificationTarget { chat, offer, order }

class NotificationPayload {
  final NotificationTarget target;
  final String id;

  NotificationPayload({required this.target, required this.id});

  String toJson() {
    return "${target.name}:$id";
  }

  static NotificationPayload? fromString(String? payloadStr) {
    if (payloadStr == null || !payloadStr.contains(':')) return null;
    final parts = payloadStr.split(':');
    if (parts.length != 2) return null;

    try {
      final target = NotificationTarget.values.firstWhere((e) => e.name == parts[0]);
      return NotificationPayload(target: target, id: parts[1]);
    } catch (e) {
      return null;
    }
  }
}

class NotificationRouter {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static NotificationPayload? _pendingPayload;

  static void open(NotificationPayload p) {
    if (navigatorKey.currentState == null) {
      _pendingPayload = p;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_pendingPayload != null) {
          _openNow(_pendingPayload!);
          _pendingPayload = null;
        }
      });
      return;
    }
    _openNow(p);
  }

  static void _openNow(NotificationPayload p) {
    navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => _PlaceholderDestination(payload: p),
      ),
    );
  }
}

class _PlaceholderDestination extends StatelessWidget {
  final NotificationPayload payload;

  const _PlaceholderDestination({required this.payload});

  @override
  Widget build(BuildContext context) {
    String title = "";
    switch (payload.target) {
      case NotificationTarget.chat:
        title = "Opening chat #${payload.id}";
        // TODO: replace with ChatPage(id)
        break;
      case NotificationTarget.offer:
        title = "Opening offer #${payload.id}";
        // TODO: replace with OfferPage(id)
        break;
      case NotificationTarget.order:
        title = "Opening order tracking #${payload.id}";
        // TODO: replace with OrderTrackingPage(id)
        break;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Placeholder')),
      body: Center(
        child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}