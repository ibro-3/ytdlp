import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/download/data/android_notification_service.dart';
import '../features/download/data/android_snarf_service.dart';
import '../features/download/data/desktop_notification_service.dart';
import '../features/download/data/desktop_yt_dlp_service.dart';
import '../features/download/data/download_log_service.dart';
import '../features/download/data/download_repository.dart';
import '../features/download/data/notification_service.dart';
import '../features/download/data/search_history_repository.dart';
import '../features/download/data/yt_dlp_service.dart';
import '../features/settings/data/settings_repository.dart';
import '../features/settings/data/update_service.dart';
import 'platform.dart';

final downloadRepositoryProvider = Provider<DownloadRepository>(
  (ref) => DownloadRepository(),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(),
);

final searchHistoryRepositoryProvider = Provider<SearchHistoryRepository>(
  (ref) => SearchHistoryRepository(),
);

final updateServiceProvider = Provider<UpdateService>((ref) => UpdateService());

final downloadLogServiceProvider = Provider<DownloadLogService>(
  (ref) => DownloadLogService(),
);

final snarfServiceProvider = Provider<SnarfService>((ref) {
  return AppPlatform.isAndroid
      ? AndroidSnarfService(logService: ref.read(downloadLogServiceProvider))
      : DesktopSnarfService(logService: ref.read(downloadLogServiceProvider));
});

/// `local_notifier` only supports desktop; Android uses a no-op service.
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return AppPlatform.isAndroid
      ? AndroidNotificationService()
      : DesktopNotificationService();
});

/// Focus node for the URL field on the Download screen.
/// Created once and kept alive; AppShell shortcuts can request focus on it.
final urlFieldFocusProvider = Provider<FocusNode>((ref) {
  final node = FocusNode(debugLabel: 'urlField');
  ref.onDispose(node.dispose);
  return node;
});

/// Focus node for the search field on the Library screen.
final librarySearchFocusProvider = Provider<FocusNode>((ref) {
  final node = FocusNode(debugLabel: 'librarySearch');
  ref.onDispose(node.dispose);
  return node;
});
