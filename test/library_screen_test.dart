import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/providers.dart';
import 'package:snarf/core/theme/app_theme.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/notification_service.dart';
import 'package:snarf/features/download/data/search_history_repository.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/library/presentation/library_detail_screen.dart';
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

Widget _app() {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: LibraryScreen()),
      ),
      GoRoute(
        path: '/library/:id',
        builder: (context, state) =>
            LibraryDetailScreen(taskId: state.pathParameters['id']!),
      ),
    ],
  );
  return MaterialApp.router(
    theme: AppTheme.build(
      brightness: Brightness.light,
      dynamicScheme: null,
      dynamicColor: false,
    ),
    routerConfig: router,
  );
}

void main() {
  testWidgets('library item can be deleted and restored with Undo', (
    tester,
  ) async {
    final task = DownloadTask(
      id: 'task-1',
      url: 'https://example.test/video',
      title: 'A saved video',
      formatId: 'best',
      formatLabel: 'Best',
      status: DownloadStatus.completed,
      createdAt: DateTime.utc(2026, 11, 27),
      progress: 1,
      filePath: '/tmp/video.mp4',
    );
    final repo = _Repo([task]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRepositoryProvider.overrideWithValue(repo),
          searchHistoryRepositoryProvider.overrideWithValue(
            _FakeSearchHistoryRepository(),
          ),
          settingsRepositoryProvider.overrideWithValue(_SettingsRepo()),
          snarfServiceProvider.overrideWithValue(_Service()),
          notificationServiceProvider.overrideWithValue(
            const NoopNotificationService(),
          ),
        ],
        child: _app(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('A saved video'), findsOneWidget);

    // The library row opens a details sheet where actions now live.
    await tester.tap(find.text('A saved video'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete download?'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(find.text('A saved video'), findsNothing);
    expect(find.text('Download deleted.'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('A saved video'), findsOneWidget);
  });

  testWidgets('expanded windows show a list-detail supporting pane', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(() => tester.view.reset());

    final task = DownloadTask(
      id: 'task-2',
      url: 'https://example.test/video',
      title: 'A saved video',
      formatId: 'best',
      formatLabel: 'Best',
      status: DownloadStatus.completed,
      createdAt: DateTime.utc(2026, 11, 27),
      progress: 1,
      filePath: '/tmp/video.mp4',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRepositoryProvider.overrideWithValue(_Repo([task])),
          searchHistoryRepositoryProvider.overrideWithValue(
            _FakeSearchHistoryRepository(),
          ),
          settingsRepositoryProvider.overrideWithValue(_SettingsRepo()),
          snarfServiceProvider.overrideWithValue(_Service()),
          notificationServiceProvider.overrideWithValue(
            const NoopNotificationService(),
          ),
        ],
        child: _app(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Select a download to see its details.'), findsOneWidget);
    await tester.tap(find.text('A saved video'));
    await tester.pumpAndSettle();

    // Details render inline instead of opening a modal sheet.
    expect(find.text('Select a download to see its details.'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Share'), findsOneWidget);
  });
}
