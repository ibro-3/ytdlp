import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/core/providers.dart';
import 'package:snarf/features/download/application/download_controller.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/notification_service.dart';
import 'package:snarf/features/download/data/search_history_repository.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/settings_repository.dart';

class _MemoryDownloadRepository extends DownloadRepository {
  _MemoryDownloadRepository()
    : super(directoryFactory: () async => Directory.systemTemp);

  List<DownloadTask> stored = const [];

  @override
  Future<List<DownloadTask>> load() async => stored;

  @override
  Future<void> save(List<DownloadTask> tasks) async {
    stored = tasks;
  }
}

class _MemorySearchHistoryRepository extends SearchHistoryRepository {
  _MemorySearchHistoryRepository()
    : super(directoryFactory: () async => Directory.systemTemp);

  List<String> stored = const [];

  @override
  Future<List<String>> load() async => stored;

  @override
  Future<void> save(List<String> history) async {
    stored = history;
  }
}

class _SettingsRepository extends SettingsRepository {
  _SettingsRepository(this.settings)
    : super(directoryFactory: () async => Directory.systemTemp);

  final AppSettings settings;

  @override
  Future<AppSettings> load() async => settings;
}

class _QueueService implements SnarfService {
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
  final starts = <String>[];
  final controllers = <String, StreamController<DownloadProgress>>{};
  final firstStarted = Completer<void>();

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {
    starts.add(request.taskId);
    final controller = StreamController<DownloadProgress>();
    controllers[request.taskId] = controller;
    if (!firstStarted.isCompleted) firstStarted.complete();
    yield* controller.stream;
  }

  void finish(String id) {
    controllers[id]?.add(
      DownloadProgress(
        taskId: id,
        progress: 1,
        isFinished: true,
        filePath: '/tmp/$id.mp4',
      ),
    );
    controllers[id]?.close();
  }

  void fail(String id) {
    controllers[id]?.addError(const SnarfException('network error'));
    controllers[id]?.close();
  }

  @override
  Future<void> cancel(String taskId) async {
    controllers[taskId]?.close();
  }

  @override
  Future<VideoInfo> inspect(String url, {required String binaryPath}) async =>
      throw UnimplementedError();

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  }) async => throw UnimplementedError();

  @override
  Future<String?> resolveBinary(String configuredPath) async => '/fake/yt-dlp';

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async =>
      ProcessResult(0, 0, '', '');
}

class _InspectFallbackService extends _QueueService {
  @override
  Future<VideoInfo> inspect(String url, {required String binaryPath}) async =>
      VideoInfo(id: 'v', title: 'A video', formats: [_format]);

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  }) async => PlaylistInfo(id: '', title: '', entries: const []);
}

const _format = FormatOption(
  id: 'best',
  label: 'Best',
  extension: 'mp4',
  tier: 'best',
);

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 20));

ProviderContainer _container({
  required _QueueService service,
  required _MemoryDownloadRepository repository,
  AppSettings settings = const AppSettings(),
}) {
  return ProviderContainer(
    overrides: [
      snarfServiceProvider.overrideWithValue(service),
      downloadRepositoryProvider.overrideWithValue(repository),
      searchHistoryRepositoryProvider.overrideWithValue(
        _MemorySearchHistoryRepository(),
      ),
      notificationServiceProvider.overrideWithValue(
        const NoopNotificationService(),
      ),
      settingsRepositoryProvider.overrideWithValue(
        _SettingsRepository(settings),
      ),
    ],
  );
}

DownloadTask _task(ProviderContainer container, String id) {
  return container
      .read(downloadControllerProvider)
      .tasks
      .firstWhere((task) => task.id == id);
}

Future<String> _start(ProviderContainer container, String url) async {
  final beforeIds = container
      .read(downloadControllerProvider)
      .tasks
      .map((task) => task.id)
      .toSet();
  await container
      .read(downloadControllerProvider.notifier)
      .start(url: url, format: _format, title: url);
  final tasksAfter = container.read(downloadControllerProvider).tasks;
  return tasksAfter.firstWhere((task) => !beforeIds.contains(task.id)).id;
}

void main() {
  test('downloads are queued one at a time', () async {
    final service = _QueueService();
    final container = _container(
      service: service,
      repository: _MemoryDownloadRepository(),
    );
    addTearDown(container.dispose);

    final first = await _start(container, 'https://example.test/1');
    await service.firstStarted.future;
    await _start(container, 'https://example.test/2');
    await _settle();

    expect(service.starts, hasLength(1));
    expect(_task(container, first).status, DownloadStatus.downloading);
    expect(
      container.read(downloadControllerProvider).tasks.last.status,
      DownloadStatus.queued,
    );

    service.finish(first);
    await _settle();

    expect(service.starts, hasLength(2));
  });

  test('pausing frees the queue slot and resuming waits for it', () async {
    final service = _QueueService();
    final container = _container(
      service: service,
      repository: _MemoryDownloadRepository(),
    );
    addTearDown(container.dispose);

    final first = await _start(container, 'https://example.test/1');
    await service.firstStarted.future;
    await container.read(downloadControllerProvider.notifier).pause(first);
    await _settle();

    expect(_task(container, first).status, DownloadStatus.paused);
    final second = await _start(container, 'https://example.test/2');
    await _settle();
    expect(service.starts, contains(second));

    await container.read(downloadControllerProvider.notifier).resume(first);
    await _settle();
    expect(_task(container, first).status, DownloadStatus.queued);
    expect(service.starts, hasLength(2));

    service.finish(second);
    await _settle();
    expect(service.starts, hasLength(3));
    expect(service.starts.last, first);
  });

  test('a failure is retried once, then marked failed', () async {
    final service = _QueueService();
    final container = _container(
      service: service,
      repository: _MemoryDownloadRepository(),
      settings: const AppSettings(autoRetry: true, maxRetries: 1),
    );
    addTearDown(container.dispose);

    final id = await _start(container, 'https://example.test/1');
    await service.firstStarted.future;
    service.fail(id);
    await _settle();

    final afterFirstFailure = _task(container, id);
    expect(afterFirstFailure.status, DownloadStatus.queued);
    expect(afterFirstFailure.attempt, 1);

    // The second attempt is started by the backoff timer; drive it by
    // re-queuing through resume-like state after the scheduled delay.
    await Future<void>.delayed(const Duration(seconds: 2));
    await _settle();
    expect(service.starts, hasLength(2));

    service.fail(id);
    await _settle();
    expect(_task(container, id).status, DownloadStatus.failed);
  });

  test('a playlist batch queues every entry with the shared format', () async {
    final service = _QueueService();
    final container = _container(
      service: service,
      repository: _MemoryDownloadRepository(),
    );
    addTearDown(container.dispose);

    final playlist = PlaylistInfo(
      id: 'playlist-1',
      title: 'A playlist',
      entries: [
        const PlaylistEntry(
          id: '1',
          title: 'First',
          url: 'https://example.test/1',
        ),
        const PlaylistEntry(
          id: '2',
          title: 'Second',
          url: 'https://example.test/2',
        ),
      ],
    );
    await container
        .read(downloadControllerProvider.notifier)
        .startBatch(
          playlist: playlist,
          entries: playlist.entries,
          format: _format,
        );
    await _settle();

    final tasks = container.read(downloadControllerProvider).tasks;
    expect(tasks, hasLength(2));
    expect(tasks.map((task) => task.playlistId), everyElement('playlist-1'));
    expect(tasks.map((task) => task.playlistIndex), orderedEquals([1, 2]));
    expect(tasks.map((task) => task.formatId), everyElement('best'));
    expect(service.starts, hasLength(1));
  });

  test('reorder swaps queue entries', () async {
    final service = _QueueService();
    final container = _container(
      service: service,
      repository: _MemoryDownloadRepository(),
    );
    addTearDown(container.dispose);

    final first = await _start(container, 'https://example.test/1');
    await service.firstStarted.future;
    final second = await _start(container, 'https://example.test/2');
    await _settle();
    service.finish(first);
    await _settle();
    service.finish(second);
    await _settle();

    final before = container
        .read(downloadControllerProvider)
        .tasks
        .map((task) => task.id)
        .toList();
    await container.read(downloadControllerProvider.notifier).reorder(0, 1);
    final after = container
        .read(downloadControllerProvider)
        .tasks
        .map((task) => task.id)
        .toList();

    expect(after, [before[1], before[0]]);
  });

  test(
    'playlist mode on a single video falls back to the video view',
    () async {
      final container = _container(
        service: _InspectFallbackService(),
        repository: _MemoryDownloadRepository(),
      );
      addTearDown(container.dispose);

      await container
          .read(downloadControllerProvider.notifier)
          .inspect('https://example.test/video', playlist: true);
      await _settle();

      final state = container.read(downloadControllerProvider);
      expect(state.inspected?.title, 'A video');
      expect(state.inspectedPlaylist, isNull);
      expect(state.error, isNull);
    },
  );
}
