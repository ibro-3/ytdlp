import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:snarf/core/providers.dart';
import 'package:snarf/core/theme/app_theme.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/search_history_repository.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/settings_repository.dart';
import 'package:snarf/shared/share_card.dart';
import 'package:snarf/shared/spring_in.dart';

class _FakeRepo extends DownloadRepository {
  _FakeRepo() : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<List<DownloadTask>> load() async => const [];
}

class _FakeSettingsRepo extends SettingsRepository {
  _FakeSettingsRepo()
    : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<AppSettings> load() async => const AppSettings();
}

class _FakeHistoryRepo extends SearchHistoryRepository {
  _FakeHistoryRepo()
    : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<List<String>> load() async => const [];

  @override
  Future<void> save(List<String> history) async {}
}

/// Returns a fully-inspected video so the share card takes the hero path.
class _InspectingService implements SnarfService {
  @override
  Future<String?> resolveBinary(String configuredPath) async => '/bin/yt-dlp';

  @override
  Future<VideoInfo> inspect(String url, {required String binaryPath}) =>
      inspectWithConfig(url, binaryPath: binaryPath);

  @override
  Future<VideoInfo> inspectWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async => VideoInfo(
    id: 'abc',
    title: 'A beautifully inspected video title',
    channel: 'Test Channel',
    durationSeconds: 185,
    thumbnailUrl: null,
    formats: const [],
  );

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  }) => throw UnimplementedError();

  @override
  Future<PlaylistInfo> inspectPlaylistWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => throw UnimplementedError();

  @override
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async => const [];

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {}

  @override
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async => '';

  @override
  Future<void> cancel(String taskId) async {}

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async =>
      ProcessResult(0, 0, '', '');
}

/// Fails inspection so the share card takes the compact fallback path.
class _FailingService implements SnarfService {
  @override
  Future<String?> resolveBinary(String configuredPath) async => '/bin/yt-dlp';

  @override
  Future<VideoInfo> inspect(String url, {required String binaryPath}) =>
      throw StateError('inspect failed');

  @override
  Future<VideoInfo> inspectWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => throw StateError('inspect failed');

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  }) => throw UnimplementedError();

  @override
  Future<PlaylistInfo> inspectPlaylistWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => throw UnimplementedError();

  @override
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async => const [];

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {}

  @override
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async => '';

  @override
  Future<void> cancel(String taskId) async {}

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async =>
      ProcessResult(0, 0, '', '');
}

/// Pump this widget to open the share card once the harness is mounted.
class _OpenShareCard extends ConsumerStatefulWidget {
  const _OpenShareCard({required this.url});

  final String url;

  @override
  ConsumerState<_OpenShareCard> createState() => _OpenShareCardState();
}

class _OpenShareCardState extends ConsumerState<_OpenShareCard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(showShareCard(context, ref, widget.url));
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

void main() {
  testWidgets('inspected share card shows the hero metadata card', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRepositoryProvider.overrideWithValue(_FakeRepo()),
          searchHistoryRepositoryProvider.overrideWithValue(_FakeHistoryRepo()),
          settingsRepositoryProvider.overrideWithValue(_FakeSettingsRepo()),
          snarfServiceProvider.overrideWithValue(_InspectingService()),
        ],
        child: MaterialApp(
          theme: AppTheme.build(
            brightness: Brightness.light,
            dynamicScheme: null,
            dynamicColor: false,
          ),
          home: const _OpenShareCard(url: 'https://example.test/watch?v=abc'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('A beautifully inspected video title'), findsOneWidget);
    expect(find.textContaining('Test Channel'), findsOneWidget);
    // 185 seconds -> 3m 05s via AppFormat.duration.
    expect(find.textContaining('3m 05s'), findsOneWidget);
  });

  testWidgets('reduce motion skips the hero entrance animation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          theme: AppTheme.build(
            brightness: Brightness.light,
            dynamicScheme: null,
            dynamicColor: false,
          ),
          home: const SpringIn(child: Text('no motion')),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // With reduce motion the child is returned directly — no Transform/Opacity
    // wrapper from SpringIn (M3 publishes no scheme-swap rule; this is our
    // design decision).
    expect(find.text('no motion'), findsOneWidget);
    expect(
      find.ancestor(
        of: find.text('no motion'),
        matching: find.byType(Transform),
      ),
      findsNothing,
    );
  });

  testWidgets('failed inspection falls back to the compact row', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRepositoryProvider.overrideWithValue(_FakeRepo()),
          searchHistoryRepositoryProvider.overrideWithValue(_FakeHistoryRepo()),
          settingsRepositoryProvider.overrideWithValue(_FakeSettingsRepo()),
          snarfServiceProvider.overrideWithValue(_FailingService()),
        ],
        child: MaterialApp(
          theme: AppTheme.build(
            brightness: Brightness.light,
            dynamicScheme: null,
            dynamicColor: false,
          ),
          home: const _OpenShareCard(url: 'https://example.test/watch?v=abc'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    // The raw URL is shown instead of an inspected title/channel/duration.
    expect(find.text('https://example.test/watch?v=abc'), findsWidgets);
    expect(find.textContaining('Test Channel'), findsNothing);
  });
}
