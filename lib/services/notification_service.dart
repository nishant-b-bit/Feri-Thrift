import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'notification_preferences_service.dart';
import 'notification_router.dart';

enum PermissionState { granted, denied, permanentlyDenied }

class NotificationService with WidgetsBindingObserver {
  static final NotificationService instance = NotificationService._internal();
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  bool isRegistered = true;
  ValueNotifier<PermissionState> permissionState = ValueNotifier(PermissionState.granted);

  Future<void> init() async {
    WidgetsBinding.instance.addObserver(this);

    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    // CORRECT SYNTAX FOR V19.0.0+
    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          final payload = NotificationPayload.fromString(response.payload);
          if (payload != null) NotificationRouter.open(payload);
        }
      },
    );

    final launchDetails = await _localNotifications.getNotificationAppLaunchDetails();
    if (launchDetails != null && launchDetails.didNotificationLaunchApp) {
      final payloadStr = launchDetails.notificationResponse?.payload;
      if (payloadStr != null) {
        final payload = NotificationPayload.fromString(payloadStr);
        if (payload != null) NotificationRouter.open(payload);
      }
    }

    _createChannel('messages', 'Messages', 'New chat messages');
    _createChannel('offers', 'Offers', 'Price offers and counter-offers');
    _createChannel('orders', 'Order updates', 'Shipped, delivered, tracking');
    _createChannel('promotions', 'Promotions', 'Deals, discounts and reward points');
    _createChannel('security', 'Security alerts', 'Login alerts, password changes');

    await _refreshPermission();
  }

  Future<void> _createChannel(String id, String name, String desc) async {
    final androidPlugin = _localNotifications.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.createNotificationChannel(
      AndroidNotificationChannel(id, name, description: desc, importance: Importance.high),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermission();
    }
  }

  Future<PermissionState> checkPermission() async {
    final status = await Permission.notification.status;
    if (status.isGranted) return PermissionState.granted;
    if (status.isPermanentlyDenied) return PermissionState.permanentlyDenied;
    return PermissionState.denied;
  }

  Future<PermissionState> requestPermission() async {
    final status = await Permission.notification.request();
    final result = await checkPermission();
    permissionState.value = result;
    return result;
  }

  Future<void> openSystemSettings() async {
    await openAppSettings();
  }

  Future<void> _refreshPermission() async {
    permissionState.value = await checkPermission();
  }

  Future<void> registerDevice() async {
    isRegistered = true;
    if (permissionState.value == PermissionState.denied) {
      await requestPermission();
    }
  }

  Future<void> unregisterDevice() async {
    isRegistered = false;
    await _localNotifications.cancelAll();
    debugPrint("Push notifications unregistered and tray cleared");
  }

  Future<bool> deliver(NotificationCategory category, String title, String body, {NotificationPayload? payload}) async {
    if (!isRegistered) return false;
    if (permissionState.value != PermissionState.granted) return false;
    if (!NotificationPreferencesService.instance.isEnabled(category)) return false;

    final androidDetails = AndroidNotificationDetails(
      category.name,
      category.name.toUpperCase(),
      channelDescription: category.description,
      importance: Importance.high,
      priority: Priority.high,
    );

    // CORRECT SYNTAX FOR V19.0.0+
    await _localNotifications.show(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: title,
      body: body,
      notificationDetails: NotificationDetails(android: androidDetails),
      payload: payload?.toJson(),
    );

    debugPrint("Notification delivered: $title");
    return true;
  }

  void onRemoteMessage(Map<String, dynamic> data) {
    final type = data['type'];
    final id = data['id'] ?? '';
    final title = data['title'] ?? 'New Notification';
    final body = data['body'] ?? '';

    NotificationTarget? target;
    NotificationCategory? category;

    if (type == 'chat') { target = NotificationTarget.chat; category = NotificationCategory.messages; }
    if (type == 'offer') { target = NotificationTarget.offer; category = NotificationCategory.offers; }
    if (type == 'order') { target = NotificationTarget.order; category = NotificationCategory.orders; }

    if (target != null && category != null) {
      deliver(category, title, body, payload: NotificationPayload(target: target, id: id));
    }
  }
}