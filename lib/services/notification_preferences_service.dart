import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum NotificationCategory {
  messages,
  offers,
  orders,
  promotions,
  security;

  String get label {
    switch (this) {
      case NotificationCategory.messages: return 'Messages';
      case NotificationCategory.offers: return 'Offers';
      case NotificationCategory.orders: return 'Order updates';
      case NotificationCategory.promotions: return 'Promotions';
      case NotificationCategory.security: return 'Security & payment alerts';
    }
  }

  String get description {
    switch (this) {
      case NotificationCategory.messages: return 'New chat messages from buyers and sellers';
      case NotificationCategory.offers: return 'Price offers and counter-offers';
      case NotificationCategory.orders: return 'Order updates: shipped, delivered, tracking';
      case NotificationCategory.promotions: return 'Deals, discounts and reward points';
      case NotificationCategory.security: return 'Login alerts, password changes and payment confirmations';
    }
  }

  IconData get icon {
    switch (this) {
      case NotificationCategory.messages: return Icons.chat_bubble_outline;
      case NotificationCategory.offers: return Icons.local_offer_outlined;
      case NotificationCategory.orders: return Icons.local_shipping_outlined;
      case NotificationCategory.promotions: return Icons.campaign_outlined;
      case NotificationCategory.security: return Icons.lock_outline;
    }
  }
}

class NotificationPreferencesService extends ChangeNotifier {
  static final NotificationPreferencesService instance = NotificationPreferencesService._internal();
  NotificationPreferencesService._internal();

  final Map<NotificationCategory, bool> _prefs = {
    for (var c in NotificationCategory.values) c: true,
  };

  bool isCritical(NotificationCategory category) => category == NotificationCategory.security;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    for (var category in NotificationCategory.values) {
      if (isCritical(category)) {
        _prefs[category] = true;
      } else {
        final key = 'notif_${category.name}';
        _prefs[category] = prefs.getBool(key) ?? true;
      }
    }
    notifyListeners();
  }

  bool isEnabled(NotificationCategory c) {
    if (isCritical(c)) return true;
    return _prefs[c] ?? true;
  }

  Map<NotificationCategory, bool> get all => Map.unmodifiable(_prefs);

  Future<void> setEnabled(NotificationCategory c, bool value) async {
    if (isCritical(c)) return;

    final previous = _prefs[c];
    _prefs[c] = value;
    notifyListeners(); // Optimistic update

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('notif_${c.name}', value);
    } catch (e) {
      _prefs[c] = previous ?? true; // Rollback
      notifyListeners();
      rethrow;
    }
  }
}