import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app.dart';
import 'core/deep_link.dart';
import 'core/fdroid.dart';
import 'core/platform.dart';
import 'core/providers.dart';
import 'features/download/application/download_controller.dart';
import 'features/download/application/observe_sources_controller.dart';
import 'features/settings/application/settings_controller.dart';
import 'features/settings/data/backup_service.dart';
import 'features/settings/data/cleanup_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Clean paths for deep links (and for the web build, should one be added).
  usePathUrlStrategy();
  // Consume a cold-start link before the router is created so it can choose
  // its initial location instead of navigating after the first frame.
  await IncomingLink.consumeInitial();
  final container = ProviderContainer();
  final appName = container.read(appLocalizationsProvider).appTitle;
  unawaited(
    container.read(notificationServiceProvider).initialize(appName: appName),
  );
  // Weekly automatic backup check. Settings load asynchronously from disk,
  // so defer until the first frame has had a chance to complete the read.
  unawaited(
    Future<void>.delayed(const Duration(milliseconds: 500), () async {
      final settings = container.read(settingsProvider);
      if (settings.autoBackup) {
        final tasks = container.read(downloadControllerProvider).tasks;
        await BackupService().createWeeklyIfDue(
          settings: settings,
          tasks: tasks,
          sources: container.read(observeSourcesProvider),
          searchHistory: container
              .read(downloadControllerProvider)
              .searchHistory,
        );
      }
      await CleanupService().runIfDue(settings);
    }),
  );
  // Optional startup self-update. yt-dlp changes extractors frequently, so
  // keeping it current avoids "no formats found" failures.
  unawaited(
    Future<void>.delayed(const Duration(seconds: 2), () async {
      final settings = container.read(settingsProvider);
      if (kFdroid || !settings.updating.autoUpdate) return;
      try {
        final service = container.read(snarfServiceProvider);
        final binary = await service.resolveBinary(settings.ytDlpPath);
        if (binary == null) return;
        if (AppPlatform.isAndroid) {
          await service.updateBinary('');
        } else {
          await container
              .read(updateServiceProvider)
              .updateYtDlp(binary, settings.updating.updateChannel);
        }
      } on Object {
        // Startup updates are best-effort and never block the app.
      }
    }),
  );
  runApp(
    UncontrolledProviderScope(container: container, child: const SnarfApp()),
  );
}
