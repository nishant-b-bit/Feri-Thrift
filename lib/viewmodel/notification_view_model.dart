import 'package:flutter/material.dart';

import '../repository/notification_preferences_repository.dart';
import '../repository/notification_repository.dart';

class NotificationViewModel extends ChangeNotifier {
  static final NotificationViewModel instance = NotificationViewModel._internal();

  NotificationViewModel._internal() {
    NotificationPreferencesRepository.instance.addListener(notifyListeners);
    NotificationRepository.instance.permissionState.addListener(notifyListeners);
  }

  bool isEnabled(NotificationCategory category) {
    return NotificationPreferencesRepository.instance.isEnabled(category);
  }

  Future<void> setEnabled(NotificationCategory category, bool value) async {
    await NotificationPreferencesRepository.instance.setEnabled(category, value);
    notifyListeners();
  }

  ValueNotifier<PermissionState> get permissionState =>
      NotificationRepository.instance.permissionState;

  Future<void> requestPermission() async {
    await NotificationRepository.instance.requestPermission();
  }

  void openSystemSettings() {
    NotificationRepository.instance.openSystemSettings();
  }

  void simulateNotification(Map<String, dynamic> data) {
    NotificationRepository.instance.onRemoteMessage(data);
  }
}
