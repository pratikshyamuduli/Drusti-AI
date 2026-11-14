import 'package:flutter/services.dart';

class NotificationPermissionService {
  NotificationPermissionService._();

  static const MethodChannel _channel = MethodChannel(
    'org.drustiai.mobile/notification_access',
  );

  static Future<bool> hasNotificationAccess() async {
    return await _channel.invokeMethod<bool>('isNotificationAccessGranted') ??
        false;
  }

  static Future<bool> areAlertsEnabled() async {
    return await _channel.invokeMethod<bool>('areAppNotificationsEnabled') ??
        false;
  }

  static Future<void> openNotificationAccessSettings() async {
    await _channel.invokeMethod<bool>('openNotificationAccessSettings');
  }

  static Future<bool> requestAlertPermission() async {
    return await _channel.invokeMethod<bool>('requestPostNotifications') ??
        false;
  }
}
