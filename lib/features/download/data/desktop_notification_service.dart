import 'package:local_notifier/local_notifier.dart';

import 'notification_service.dart';

/// Uses the OS notification center via `local_notifier`.
///
/// Any platform error is swallowed — notifications are a convenience and
/// must never break a download or the app itself.
class DesktopNotificationService implements NotificationService {
  bool _initialized = false;

  @override
  Future<void> initialize({String? appName}) async {
    if (_initialized) return;
    try {
      await localNotifier.setup(appName: appName ?? 'Snarf');
      _initialized = true;
    } on Object {
      _initialized = true; // avoid retrying a failing platform channel
    }
  }

  Future<void> _show({
    required String title,
    required String body,
    required String subtitle,
  }) async {
    await initialize();
    try {
      await LocalNotification(
        title: title,
        subtitle: subtitle,
        body: body,
      ).show();
    } on Object {
      // Ignore unsupported notification daemons / missing dependencies.
    }
  }

  @override
  Future<void> notifySuccess(
    String title,
    String body, {
    String? subtitle,
    String? taskId,
  }) {
    return _show(
      title: title,
      subtitle: subtitle ?? 'Download complete',
      body: body,
    );
  }

  @override
  Future<void> notifyFailure(
    String title,
    String body, {
    String? subtitle,
    String? taskId,
  }) {
    return _show(
      title: title,
      subtitle: subtitle ?? 'Download failed',
      body: body,
    );
  }
}
