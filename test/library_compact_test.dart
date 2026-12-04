import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/providers.dart';
import 'package:snarf/core/theme/app_theme.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/notification_service.dart';
import 'package:snarf/features/download/data/search_history_repository.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/library/presentation/library_screen.dart';

class _Repo extends DownloadRepository {
  _Repo() : super(directoryFactory: () async => Directory.systemTemp);
  @override
  Future<List<DownloadTask>> load() async => const [];
  @override
  Future<void> save(List<DownloadTask> value) async {}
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

void main() {
  testWidgets('library search not crammed on phone (360dp, no overflow)', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (c, s) => const Scaffold(body: LibraryScreen()),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadRepositoryProvider.overrideWithValue(_Repo()),
          snarfServiceProvider.overrideWithValue(_Service()),
          notificationServiceProvider.overrideWithValue(
            const NoopNotificationService(),
          ),
          searchHistoryRepositoryProvider.overrideWithValue(_NoopHistory()),
        ],
        child: MaterialApp.router(
          theme: AppTheme.build(
            brightness: Brightness.light,
            dynamicScheme: null,
            dynamicColor: false,
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsWidgets);
  });
}

class _NoopHistory implements SearchHistoryRepository {
  @override
  Future<List<String>> load() async => const [];
  @override
  Future<void> save(List<String> history) async {}
}
