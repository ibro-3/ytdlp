/// Desktop notifications for completed/failed downloads.
abstract interface class NotificationService {
  /// [appName] and the notification subtitles are supplied by the caller so
  /// they follow the active UI locale. Defaults keep unit tests simple.
  Future<void> initialize({String? appName});

  Future<void> notifySuccess(String title, String body, {String? subtitle});

  Future<void> notifyFailure(String title, String body, {String? subtitle});
}

/// No-op implementation, useful in tests and on platforms without support.
class NoopNotificationService implements NotificationService {
  const NoopNotificationService();

  @override
  Future<void> initialize({String? appName}) async {}

  @override
  Future<void> notifySuccess(
    String title,
    String body, {
    String? subtitle,
  }) async {}

  @override
  Future<void> notifyFailure(
    String title,
    String body, {
    String? subtitle,
  }) async {}
}
