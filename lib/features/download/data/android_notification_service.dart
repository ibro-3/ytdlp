import 'package:flutter/services.dart';

import 'notification_service.dart';

/// Android completion alerts. The persistent progress notification belongs to
/// the foreground service; this channel posts a separate, dismissible alert
/// when a download finishes or finally fails.
class AndroidNotificationService implements NotificationService {
  static const _channel = MethodChannel('com.ibro3.snarf/platform');

  @override
  Future<void> initialize({String? appName}) async {
    // The POST_NOTIFICATIONS permission is requested when the foreground
    // download session starts, so no separate setup is needed here.
  }

  @override
  Future<void> notifySuccess(String title, String body, {String? subtitle}) =>
      _notify(title, subtitle == null ? body : '$subtitle\n$body', false);

  @override
  Future<void> notifyFailure(String title, String body, {String? subtitle}) =>
      _notify(title, subtitle == null ? body : '$subtitle\n$body', true);

  Future<void> _notify(String title, String body, bool failure) async {
    try {
      await _channel.invokeMethod<void>('notifyCompletion', {
        'title': title,
        'body': body,
        'failure': failure,
      });
    } on Object {
      // Notification failures must never affect the download result.
    }
  }
}
