import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:snarf/core/providers.dart';
import 'package:snarf/core/theme/app_tokens.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/notification_service.dart';
import 'package:snarf/features/download/data/search_history_repository.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/download/presentation/download_screen.dart';
import 'package:snarf/features/library/presentation/library_screen.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/settings_repository.dart';

class _Repo extends DownloadRepository {
  _Repo(this.tasks) : super(directoryFactory: () async => Directory.systemTemp);

  List<DownloadTask> tasks;

  @override
  Future<List<DownloadTask>> load() async => tasks;

  @override
  Future<void> save(List<DownloadTask> value) async => tasks = value;
}

class _Service implements SnarfService {
  @override
  Future<VideoInfo> inspectWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspect(url, binaryPath: binaryPath);

  @override
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async => '';

  @override
  Future<PlaylistInfo> inspectPlaylistWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspectPlaylist(url, binaryPath: binaryPath);

  @override
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async => const <VideoInfo>[];
  @override
  Future<void> cancel(String taskId) async {}

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {}

  @override
  Future<VideoInfo> inspect(String url, {required String binaryPath}) async =>
      throw UnimplementedError();

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  }) async => throw UnimplementedError();

  @override
  Future<String?> resolveBinary(String configuredPath) async => null;

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async =>
      ProcessResult(0, 0, '', '');
}

class _SettingsRepo extends SettingsRepository {
  _SettingsRepo() : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<AppSettings> load() async => const AppSettings();
}

class _FakeSearchHistoryRepository extends SearchHistoryRepository {
  _FakeSearchHistoryRepository()
    : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<List<String>> load() async => const [];

  @override
  Future<void> save(List<String> history) async {}
}

final _overrides = [
  downloadRepositoryProvider.overrideWithValue(_Repo(_tasks)),
  searchHistoryRepositoryProvider.overrideWithValue(
    _FakeSearchHistoryRepository(),
  ),
  settingsRepositoryProvider.overrideWithValue(_SettingsRepo()),
  snarfServiceProvider.overrideWithValue(_Service()),
  notificationServiceProvider.overrideWithValue(
    const NoopNotificationService(),
  ),
];

List<DownloadTask> get _tasks => [
  DownloadTask(
    id: 'active',
    url: 'https://example.test/video',
    title: 'A video with a fairly long title to exercise narrow panes',
    formatId: 'best',
    formatLabel: 'Best',
    status: DownloadStatus.downloading,
    createdAt: DateTime.utc(2026, 11, 28),
    progress: 0.4,
    bytesDownloaded: 40,
    totalBytes: 100,
    speedText: '1.0 MiB/s',
  ),
  DownloadTask(
    id: 'saved',
    url: 'https://example.test/saved',
    title: 'A saved video',
    formatId: 'best',
    formatLabel: 'Best',
    status: DownloadStatus.completed,
    createdAt: DateTime.utc(2026, 11, 27),
    progress: 1,
    filePath: '/tmp/video.mp4',
  ),
];

Widget _harness(Widget child) => ProviderScope(
  overrides: _overrides,
  child: MaterialApp(
    // Deliberately independent of AppTheme.build: this test only checks that
    // the responsive widget structure fits at each breakpoint.
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: AppTokens.seedColor),
    ),
    home: Scaffold(body: child),
  ),
);

void main() {
  // Compact, medium, expanded, large and extra-large (M3, layout.md).
  for (final width in <double>[
    AppTokens.mediumBreakpoint.toDouble(),
    AppTokens.wideBreakpoint.toDouble(),
    1024,
    AppTokens.largeBreakpoint.toDouble(),
    AppTokens.extraLargeBreakpoint.toDouble(),
  ]) {
    final label = width.toStringAsFixed(0);

    testWidgets('download screen has no overflow at ${label}dp', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_harness(const DownloadScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(DownloadScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('library screen has no overflow at ${label}dp', (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_harness(const LibraryScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(LibraryScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  // Boundary-step tests at every M3 breakpoint edge to catch off-by-one
  // RenderFlex overflows. M3 breakpoints (layout.md):
  //   compact < 600, medium 600–839, expanded 840–1199,
  //   large 1200–1599, extra-large ≥ 1600.
  // We test one pixel on each side of every boundary.
  final boundarySteps = <double>[
    (AppTokens.mediumBreakpoint - 1).toDouble(), // 599
    AppTokens.mediumBreakpoint.toDouble(), // 600
    (AppTokens.wideBreakpoint - 1).toDouble(), // 839
    AppTokens.wideBreakpoint.toDouble(), // 840
    (AppTokens.largeBreakpoint - 1).toDouble(), // 1199
    AppTokens.largeBreakpoint.toDouble(), // 1200
    (AppTokens.extraLargeBreakpoint - 1).toDouble(), // 1599
    AppTokens.extraLargeBreakpoint.toDouble(), // 1600
  ];

  for (final width in boundarySteps) {
    final label = width.toStringAsFixed(0);

    testWidgets(
      'download screen has no RenderFlex overflow at ${label}dp (boundary)',
      (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_harness(const DownloadScreen()));
        await tester.pumpAndSettle();

        expect(find.byType(DownloadScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'library screen has no RenderFlex overflow at ${label}dp (boundary)',
      (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_harness(const LibraryScreen()));
        await tester.pumpAndSettle();

        expect(find.byType(LibraryScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
