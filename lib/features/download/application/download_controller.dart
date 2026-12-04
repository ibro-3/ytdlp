import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/fdroid.dart';
import '../../../core/platform.dart';
import '../../../core/providers.dart';
import '../../../core/url_validation.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/data/app_settings.dart';
import '../data/android_notification_service.dart';
import '../data/binary_resolver.dart';
import '../data/download_config.dart';
import '../data/download_task.dart';
import '../data/video_info.dart';
import '../data/yt_dlp_args.dart';
import '../data/yt_dlp_service.dart';

part 'download_controller.freezed.dart';

@freezed
abstract class DownloadState with _$DownloadState {
  const factory DownloadState({
    @Default(<DownloadTask>[]) List<DownloadTask> tasks,
    VideoInfo? inspected,
    PlaylistInfo? inspectedPlaylist,
    String? error,
    @Default(false) bool inspecting,
    @Default(false) bool searching,
    @Default(<VideoInfo>[]) List<VideoInfo> results,
    @Default(<String>[]) List<String> failedSearches,
    @Default(<String>[]) List<String> searchHistory,
  }) = _DownloadState;
}

final downloadControllerProvider =
    NotifierProvider<DownloadController, DownloadState>(DownloadController.new);

/// Owns the download queue.
///
/// Design decisions (not M3): one download at a time by default, automatic
/// retries with 2s/4s backoff, and OS notifications on completion/failure.
class DownloadController extends Notifier<DownloadState> {
  final Set<String> _running = <String>{};

  /// Tasks waiting out their retry backoff are not eligible for the queue.
  final Map<String, DateTime> _notBefore = <String, DateTime>{};

  /// Set during bulk pause so intermediate patches don't restart the queue.
  bool _suspended = false;
  late final Future<void> _loading;

  /// Timers for tasks scheduled to start in the future (restored on startup).
  final Map<String, Timer> _scheduleTimers = <String, Timer>{};

  Timer? _gateTimer;
  DateTime? _lastStarted;
  final Random _random = Random();

  @override
  DownloadState build() {
    final notifications = ref.read(notificationServiceProvider);
    if (notifications is AndroidNotificationService) {
      notifications.onRetry = (taskId) => retry(taskId);
    }
    _loading = _load();
    ref.onDispose(() {
      for (final timer in _scheduleTimers.values) {
        timer.cancel();
      }
      _scheduleTimers.clear();
      _gateTimer?.cancel();
    });
    return const DownloadState();
  }

  Future<void> _load() async {
    final l10n = ref.read(appLocalizationsProvider);
    final tasks = await ref.read(downloadRepositoryProvider).load();
    final incognito = ref.read(settingsProvider).incognitoMode;
    final history = incognito
        ? <String>[]
        : await ref.read(searchHistoryRepositoryProvider).load();
    if (ref.mounted) {
      // A leftover foreground notification from a previous process has no
      // live download behind it after a restart.
      unawaited(AppPlatform.stopBackgroundSession());
      // Downloads interrupted by an app restart are marked as failed so the
      // user can explicitly retry them rather than starting silently.
      state = state.copyWith(
        tasks: tasks
            .map(
              (task) => task.status == DownloadStatus.downloading
                  ? task.copyWith(
                      status: DownloadStatus.failed,
                      errorMessage: l10n.interruptedDownload,
                    )
                  : task,
            )
            .toList(),
        searchHistory: history,
      );
      // Re-arm timers for tasks that were scheduled before an app restart.
      for (final task in tasks) {
        if (task.scheduledAt == null) continue;
        final delay = task.scheduledAt!.difference(DateTime.now());
        if (delay > Duration.zero) {
          _armScheduleTimer(task.id, delay);
        } else {
          // The scheduled time passed while the app was closed.
          _patch(task.id, (item) => item.copyWith(scheduledAt: null));
        }
      }
      unawaited(_pumpQueue());
    }
  }

  void _armScheduleTimer(String taskId, Duration delay) {
    _scheduleTimers[taskId]?.cancel();
    _scheduleTimers[taskId] = Timer(delay, () {
      _scheduleTimers.remove(taskId);
      if (!ref.mounted) return;
      _patch(taskId, (task) => task.copyWith(scheduledAt: null));
      unawaited(_save());
      unawaited(_pumpQueue());
    });
  }

  Future<void> _save() async {
    await ref.read(downloadRepositoryProvider).save(state.tasks);
    await ref.read(searchHistoryRepositoryProvider).save(state.searchHistory);
  }

  /// Adds a URL to search history (max 20 entries, most recent first).
  /// Skipped entirely when incognito mode is active.
  void addToSearchHistory(String url) {
    if (ref.read(settingsProvider).incognitoMode) return;
    final normalized = url.trim();
    if (normalized.isEmpty) return;
    final updated = [
      normalized,
      ...state.searchHistory.where((u) => u != normalized),
    ].take(20).toList();
    state = state.copyWith(searchHistory: updated);
    unawaited(_save());
  }

  /// Clears all search history.
  Future<void> clearSearchHistory() async {
    state = state.copyWith(searchHistory: []);
    await _save();
  }

  Future<String?> _binary() async {
    final settings = ref.read(settingsProvider);
    return ref.read(snarfServiceProvider).resolveBinary(settings.ytDlpPath);
  }

  /// Bundled ffmpeg lives next to yt-dlp in the Linux release. Android uses
  /// the native library instead, so no path is sent from Dart.
  Future<String> _ffmpegPath(String binary) async {
    if (AppPlatform.isAndroid) return '';
    final settings = ref.read(settingsProvider);
    return await resolveTool(
          name: 'ffmpeg',
          configuredPath: settings.ffmpegPath,
          siblingOf: binary,
        ) ??
        '';
  }

  Future<String> _aria2cPath(String binary) async {
    if (AppPlatform.isAndroid) {
      // The bundled downloader is addressed by its native library name.
      return ref.read(settingsProvider).useAria2c ? 'libaria2c.so' : '';
    }
    if (!ref.read(settingsProvider).useAria2c) {
      return '';
    }
    final settings = ref.read(settingsProvider);
    return await resolveTool(
          name: 'aria2c',
          configuredPath: settings.aria2cPath,
          siblingOf: binary,
        ) ??
        '';
  }

  // ------------------------------------------------------------------
  // Inspect
  // ------------------------------------------------------------------

  Future<void> inspect(String url, {bool playlist = false}) async {
    final l10n = ref.read(appLocalizationsProvider);
    final invalid = UrlValidation.validate(url, l10n: l10n);
    if (invalid != null) {
      _setError(invalid);
      return;
    }
    final binary = await _binary();
    if (binary == null) {
      _setError(l10n.ytDlpNotFoundSettings);
      return;
    }
    state = state.copyWith(
      inspecting: true,
      error: null,
      inspected: null,
      inspectedPlaylist: null,
    );
    try {
      final service = ref.read(snarfServiceProvider);
      if (playlist) {
        final info = await service.inspectPlaylistWithConfig(
          url.trim(),
          binaryPath: binary,
          config: DownloadConfig.fromSettings(ref.read(settingsProvider)),
        );
        if (info.entries.isEmpty) {
          // A direct video pasted while Playlist was selected: show the video
          // instead of an empty playlist card.
          final video = await service.inspectWithConfig(
            url.trim(),
            binaryPath: binary,
            config: DownloadConfig.fromSettings(ref.read(settingsProvider)),
          );
          if (ref.mounted) {
            state = state.copyWith(
              inspecting: false,
              inspected: video,
              inspectedPlaylist: null,
            );
          }
          return;
        }
        if (ref.mounted) {
          state = state.copyWith(
            inspecting: false,
            inspectedPlaylist: info.copyWith(url: url.trim()),
          );
        }
      } else {
        final info = await service.inspectWithConfig(
          url.trim(),
          binaryPath: binary,
          config: DownloadConfig.fromSettings(ref.read(settingsProvider)),
        );
        if (ref.mounted) {
          state = state.copyWith(inspecting: false, inspected: info);
        }
      }
    } on Object catch (error) {
      if (ref.mounted) {
        state = state.copyWith(
          inspecting: false,
          error: error is UnsupportedSiteException
              ? l10n.androidUnsupportedLink
              : '$error',
        );
      }
    }
  }

  /// Processes a batch of links and/or search queries, appending results to
  /// the current list (stacked searches, as in ytdlnis).
  Future<void> search(String text, {bool stacked = true}) async {
    final input = UrlValidation.splitBatch(text);
    if (input.isEmpty) return;
    final l10n = ref.read(appLocalizationsProvider);
    final binary = await _binary();
    if (binary == null) {
      _setError(l10n.ytDlpNotFoundSettings);
      return;
    }
    final settings = ref.read(settingsProvider);
    final config = DownloadConfig.fromSettings(settings);
    final service = ref.read(snarfServiceProvider);
    if (ref.mounted) {
      state = state.copyWith(searching: true, error: null, failedSearches: []);
    }
    final results = stacked ? [...state.results] : <VideoInfo>[];
    final seen = results.map((r) => r.id).toSet();
    final failed = <String>[];
    for (final line in input) {
      try {
        final found = UrlValidation.validate(line) == null
            ? [
                await service.inspectWithConfig(
                  line,
                  binaryPath: binary,
                  config: config,
                ),
              ]
            : await service.search(
                UrlValidation.searchUrl(
                  line,
                  engine: settings.behavior.preferredSearchEngine,
                  count: settings.behavior.searchCount,
                ),
                binaryPath: binary,
                config: config,
              );
        for (final video in found) {
          if (seen.add(video.id)) results.add(video);
        }
      } on Object catch (_) {
        failed.add(line);
      }
      if (!ref.mounted) return;
      addToSearchHistory(line);
    }
    if (ref.mounted) {
      state = state.copyWith(
        searching: false,
        results: results,
        failedSearches: failed,
      );
    }
  }

  void clearResults() => state = state.copyWith(
    results: const <VideoInfo>[],
    failedSearches: const <String>[],
  );

  /// Queues a batch of result cards with one shared configuration.
  Future<void> startFromResults(
    Iterable<VideoInfo> videos, {
    required FormatOption format,
    DownloadConfig? config,
    bool saved = false,
  }) async {
    await _loading;
    final selected = videos.toList();
    if (selected.isEmpty) return;
    final now = DateTime.now();
    final tasks = <DownloadTask>[];
    for (var i = 0; i < selected.length; i++) {
      final video = selected[i];
      tasks.add(
        _newTask(
          url: video.webUrl ?? 'https://www.youtube.com/watch?v=${video.id}',
          title: video.title,
          format: format,
          thumbnailUrl: video.thumbnailUrl,
          createdAt: now.add(Duration(milliseconds: i)),
          config: config,
          saved: saved,
        ),
      );
    }
    state = state.copyWith(tasks: [...state.tasks, ...tasks]);
    unawaited(_save());
    if (!saved) await _pumpQueue();
  }

  void clearInspection() =>
      state = state.copyWith(inspected: null, inspectedPlaylist: null);

  void clearError() => state = state.copyWith(error: null);

  // ------------------------------------------------------------------
  // Queue
  // ------------------------------------------------------------------

  /// Returns the id of the created task so callers can offer an Undo action.
  Future<String?> start({
    required String url,
    required FormatOption format,
    required String title,
    String? thumbnailUrl,
    String? playlistId,
    String? playlistTitle,
    int? playlistIndex,
    String extraArgs = '',
    String filenameTemplate = '',
    DownloadConfig? config,
    bool saved = false,
    String? companionTaskId,
  }) async {
    final l10n = ref.read(appLocalizationsProvider);
    final invalid = UrlValidation.validate(url, l10n: l10n);
    if (invalid != null) {
      _setError(invalid);
      return null;
    }
    // Never let the asynchronous store load overwrite a task created during
    // the first moments of the app's life.
    await _loading;
    final binary = await _binary();
    if (binary == null) {
      _setError(l10n.ytDlpNotFoundSettings);
      return null;
    }

    final task = _newTask(
      url: url.trim(),
      title: title,
      format: format,
      thumbnailUrl: thumbnailUrl,
      playlistId: playlistId,
      playlistTitle: playlistTitle,
      playlistIndex: playlistIndex,
      extraArgs: extraArgs,
      filenameTemplate: filenameTemplate,
      config: config,
      saved: saved,
      companionTaskId: companionTaskId,
    );
    state = state.copyWith(tasks: [...state.tasks, task]);
    unawaited(_save());
    await _pumpQueue();
    return task.id;
  }

  /// Checks if a URL already exists in the download queue/history using the
  /// configured duplicate-prevention mode:
  /// `off`, `urlType`, `fullConfig` or `archive`.
  Future<DownloadTask?> findDuplicate(
    String url, {
    DownloadConfig? config,
    String? formatId,
  }) async {
    final mode = ref.read(settingsProvider).behavior.duplicateMode;
    if (mode == 'off') return null;
    await _loading;
    final normalizedUrl = url.trim();
    for (final task in state.tasks) {
      if (task.url != normalizedUrl) continue;
      if (mode == 'urlType' || mode == 'archive') {
        final a = (config?.type ?? task.config?.type ?? 'video');
        final b = task.config?.type ?? 'video';
        if (a == b) return task;
      } else if (mode == 'fullConfig') {
        final base = config ?? DownloadConfig.fallback;
        final candidate = base.copyWith(
          formatId: base.formatId.isNotEmpty ? base.formatId : (formatId ?? ''),
        );
        if (_configSignature(candidate) ==
            _configSignature(task.config ?? DownloadConfig.fallback)) {
          return task;
        }
      }
    }
    return null;
  }

  String _configSignature(DownloadConfig config) =>
      '${config.type}|${config.formatId}|${config.container}|'
      '${config.processing.toJson()}|${config.network.toJson()}';

  /// Paths already recorded in yt-dlp's download archive, used for the
  /// pre-flight duplicate dialog (yt-dlp itself also enforces the archive).
  Future<Set<String>> archivedUrls() async {
    final path = ref.read(settingsProvider).behavior.archivePath;
    if (path.isEmpty) return const <String>{};
    try {
      final lines = await File(path).readAsLines();
      return lines
          .map((line) => line.trim())
          .where((s) => s.isNotEmpty)
          .toSet();
    } on Object {
      return const <String>{};
    }
  }

  /// Queues every selected playlist entry with one shared format selection.
  ///
  /// Design decision (not in M3): one preset is applied to the whole batch
  /// instead of inspecting each entry separately, which would spawn N yt-dlp
  /// processes just to enumerate formats.
  Future<void> startBatch({
    required PlaylistInfo playlist,
    required Iterable<PlaylistEntry> entries,
    required FormatOption format,
  }) async {
    final l10n = ref.read(appLocalizationsProvider);
    await _loading;
    final binary = await _binary();
    if (binary == null) {
      _setError(l10n.ytDlpNotFoundSettings);
      return;
    }
    final selected = entries.toList();
    if (selected.isEmpty) return;
    final now = DateTime.now();
    final tasks = <DownloadTask>[];
    for (var index = 0; index < selected.length; index++) {
      final entry = selected[index];
      final invalid = UrlValidation.validate(entry.url, l10n: l10n);
      if (invalid != null) continue;
      tasks.add(
        _newTask(
          url: entry.url,
          title: entry.title,
          format: format,
          thumbnailUrl: entry.thumbnailUrl,
          playlistId: playlist.id,
          playlistTitle: playlist.title,
          playlistIndex: index + 1,
          createdAt: now.add(Duration(milliseconds: index)),
        ),
      );
    }
    if (tasks.isEmpty) return;
    state = state.copyWith(tasks: [...state.tasks, ...tasks]);
    unawaited(_save());
    await _pumpQueue();
  }

  DownloadTask _newTask({
    required String url,
    required String title,
    required FormatOption format,
    DateTime? createdAt,
    String? thumbnailUrl,
    String? playlistId,
    String? playlistTitle,
    int? playlistIndex,
    String extraArgs = '',
    String filenameTemplate = '',
    DateTime? scheduledAt,
    DownloadConfig? config,
    bool saved = false,
    String? companionTaskId,
  }) {
    return DownloadTask(
      id: const Uuid().v4(),
      url: url,
      title: title,
      // The full yt-dlp selector lives in formatId so it survives a restart;
      // resume and retry no longer have to fabricate a format.
      formatId: format.id,
      formatLabel: format.label,
      formatExtension: format.extension,
      formatTier: format.tier,
      status: DownloadStatus.queued,
      createdAt: createdAt ?? DateTime.now(),
      thumbnailUrl: thumbnailUrl,
      playlistId: playlistId,
      playlistTitle: playlistTitle,
      playlistIndex: playlistIndex,
      extraArgs: extraArgs,
      filenameTemplate: filenameTemplate,
      scheduledAt: scheduledAt,
      config: config,
      saved: saved,
      companionTaskId: companionTaskId,
    );
  }

  Future<void> _pumpQueue() async {
    if (!ref.mounted || _suspended) return;
    final settings = ref.read(settingsProvider);
    final behavior = settings.behavior;
    final now = DateTime.now();

    // Android: hold new downloads while on metered data when requested.
    if (behavior.meteredNetworkGuard && await AppPlatform.isMeteredNetwork()) {
      _recheckLater(const Duration(seconds: 30));
      return;
    }
    // Active-time window: downloads already running continue, new ones wait.
    if (behavior.scheduleWindow && !_insideWindow(behavior, now)) {
      _recheckLater(const Duration(minutes: 1));
      return;
    }
    // Configurable pause between downloads (disables real concurrency).
    final minDelay = behavior.delayMinSeconds;
    if (minDelay > 0 && _lastStarted != null) {
      final maxDelay = behavior.delayMaxSeconds < minDelay
          ? minDelay
          : behavior.delayMaxSeconds;
      final seconds = minDelay + _random.nextInt(maxDelay - minDelay + 1);
      final remaining =
          Duration(seconds: seconds) - now.difference(_lastStarted!);
      if (remaining > Duration.zero) {
        _recheckLater(remaining);
        return;
      }
    }

    final limit = settings.maxConcurrent.clamp(1, 3);
    while (_running.length < limit) {
      final next = state.tasks
          .where(
            (task) =>
                task.status == DownloadStatus.queued &&
                !task.saved &&
                !_running.contains(task.id) &&
                (task.scheduledAt == null || !task.scheduledAt!.isAfter(now)) &&
                (_notBefore[task.id] == null ||
                    !_notBefore[task.id]!.isAfter(now)),
          )
          .firstOrNull;
      if (next == null) return;
      _running.add(next.id);
      _lastStarted = DateTime.now();
      unawaited(_runDownload(next));
    }
  }

  void _recheckLater(Duration delay) {
    _gateTimer?.cancel();
    _gateTimer = Timer(delay, () {
      _gateTimer = null;
      if (ref.mounted) unawaited(_pumpQueue());
    });
  }

  bool _insideWindow(BehaviorSettings behavior, DateTime now) {
    if (behavior.windowStart.isEmpty || behavior.windowEnd.isEmpty) return true;
    final start = _minutes(behavior.windowStart);
    final end = _minutes(behavior.windowEnd);
    if (start == null || end == null) return true;
    final current = now.hour * 60 + now.minute;
    return start <= end
        ? current >= start && current <= end
        : current >= start || current <= end;
  }

  int? _minutes(String value) {
    final parts = value.split(':');
    if (parts.length != 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    return hour * 60 + minute;
  }

  Future<void> _runDownload(DownloadTask task) async {
    final l10n = ref.read(appLocalizationsProvider);
    final binary = await _binary();
    if (binary == null) {
      _running.remove(task.id);
      _failImmediately(task, l10n.ytDlpNotFound);
      await _pumpQueue();
      return;
    }
    try {
      _patch(
        task.id,
        (current) => current.copyWith(
          status: DownloadStatus.downloading,
          errorMessage: null,
        ),
      );
      unawaited(AppPlatform.startBackgroundSession(title: task.title));
      final settings = ref.read(settingsProvider);
      final ffmpegPath = await _ffmpegPath(binary);
      final aria2cPath = await _aria2cPath(binary);
      final config = task.config ?? DownloadConfig.fromSettings(settings);
      final request = DownloadRequest(
        taskId: task.id,
        url: task.url,
        formatId: task.formatId,
        outputDirectory: settings.outputDirectory,
        binaryPath: binary,
        ffmpegPath: ffmpegPath,
        aria2cPath: aria2cPath,
        useAria2c: settings.useAria2c,
        title: task.title,
        fileNameTemplate: config.filenameTemplate.isNotEmpty
            ? config.filenameTemplate
            : task.filenameTemplate.isNotEmpty
            ? task.filenameTemplate
            : settings.filenameTemplate,
        extraArgs: config.extraArgs.isNotEmpty
            ? config.extraArgs
            : task.extraArgs,
        poTokenPort: settings.poTokenEnabled
            ? (settings.poTokenPort > 0 ? settings.poTokenPort : 8077)
            : 0,
        config: config,
        downloadArchive: settings.behavior.duplicateMode == 'archive'
            ? settings.behavior.archivePath
            : '',
        updateYtDlp: !kFdroid && settings.updating.updateWhileDownloading,
        logDownloads: settings.behavior.logDownloads && !config.incognito,
      );
      final resolvedRequest = request.copyWith(
        commands: YtdlpArgs.download(request),
      );
      await for (final event
          in ref.read(snarfServiceProvider).download(resolvedRequest)) {
        if (!ref.mounted) return;
        final current = _task(task.id);
        if (current == null || current.status != DownloadStatus.downloading) {
          continue;
        }
        if (event.isFinished) {
          final extension = task.formatExtension ?? 'mp4';
          final filePath =
              event.filePath ??
              '${settings.outputDirectory}/'
                  '${_safeFileName(task.title)}.$extension';
          _patch(
            task.id,
            (item) => item.copyWith(
              status: DownloadStatus.completed,
              progress: 1,
              filePath: filePath,
              speedText: null,
              etaSeconds: null,
              errorMessage: null,
            ),
          );
          await _notifySuccess(task.title, filePath, taskId: task.id);
        } else {
          _patch(
            task.id,
            (item) => item.copyWith(
              progress: event.progress,
              bytesDownloaded: event.bytesDownloaded,
              totalBytes: event.totalBytes,
              speedText: event.speedText,
              etaSeconds: event.etaSeconds,
              speedSamples: _appendSpeed(item.speedSamples, event.speedText),
            ),
          );
          unawaited(
            AppPlatform.updateBackgroundSession(
              title: task.title,
              content: [
                '${(event.progress * 100).round()}%',
                if (event.speedText != null) event.speedText!,
                if (event.etaSeconds != null)
                  l10n.secondsLeft(event.etaSeconds!.round()),
              ].join(' · '),
              progress: (event.progress * 100).round().clamp(0, 100),
            ),
          );
        }
      }
    } on Object catch (error) {
      await _onFailure(
        task,
        error is UnsupportedSiteException
            ? l10n.androidUnsupportedLink
            : '$error',
      );
    } finally {
      _running.remove(task.id);
      if (_running.isEmpty) {
        unawaited(AppPlatform.stopBackgroundSession());
      }
      if (ref.mounted) await _pumpQueue();
    }
  }

  Future<void> _onFailure(DownloadTask task, String message) async {
    if (!ref.mounted) return;
    final l10n = ref.read(appLocalizationsProvider);
    final current = _task(task.id);
    if (current == null ||
        current.status == DownloadStatus.paused ||
        current.status == DownloadStatus.canceled) {
      return;
    }
    final settings = ref.read(settingsProvider);
    if (settings.autoRetry && current.attempt < settings.maxRetries) {
      final attempt = current.attempt + 1;
      _patch(
        task.id,
        (item) => item.copyWith(
          status: DownloadStatus.queued,
          attempt: attempt,
          errorMessage: l10n.retryStatus(attempt, settings.maxRetries, message),
        ),
      );
      // Design decision: exponential backoff starting at 2 seconds.
      final delay = Duration(seconds: 2 << (attempt - 1));
      _notBefore[task.id] = DateTime.now().add(delay);
      unawaited(_retryLater(task.id, delay));
      return;
    }
    _patch(
      task.id,
      (item) =>
          item.copyWith(status: DownloadStatus.failed, errorMessage: message),
    );
    await _notifyFailure(task.title, message, taskId: task.id);
  }

  Future<void> _retryLater(String id, Duration delay) async {
    await Future.delayed(delay);
    _notBefore.remove(id);
    if (!ref.mounted) return;
    final task = _task(id);
    if (task?.status != DownloadStatus.queued) return;
    await _pumpQueue();
  }

  void _failImmediately(DownloadTask task, String message) {
    _patch(
      task.id,
      (item) =>
          item.copyWith(status: DownloadStatus.failed, errorMessage: message),
    );
  }

  // ------------------------------------------------------------------
  // Lifecycle actions
  // ------------------------------------------------------------------

  Future<void> pause(String taskId) async {
    final task = _task(taskId);
    if (task == null ||
        task.status != DownloadStatus.downloading &&
            task.status != DownloadStatus.queued) {
      return;
    }
    await ref.read(snarfServiceProvider).cancel(taskId);
    _running.remove(taskId);
    _patch(
      taskId,
      (item) => item.copyWith(
        status: DownloadStatus.paused,
        speedText: null,
        etaSeconds: null,
      ),
    );
    await _pumpQueue();
  }

  Future<void> resume(String taskId) async {
    final task = _task(taskId);
    if (task == null || task.status != DownloadStatus.paused) return;
    _notBefore.remove(taskId);
    _patch(
      taskId,
      (item) =>
          item.copyWith(status: DownloadStatus.queued, errorMessage: null),
    );
    await _pumpQueue();
  }

  Future<void> cancel(String taskId) async {
    await ref.read(snarfServiceProvider).cancel(taskId);
    _running.remove(taskId);
    _patch(
      taskId,
      (item) => item.copyWith(
        status: DownloadStatus.canceled,
        errorMessage: null,
        speedText: null,
        etaSeconds: null,
      ),
    );
    await _pumpQueue();
  }

  Future<void> retry(String taskId) async {
    final task = _task(taskId);
    if (task == null) return;
    _notBefore.remove(taskId);
    _patch(
      taskId,
      (item) => item.copyWith(
        status: DownloadStatus.queued,
        attempt: 0,
        errorMessage: null,
      ),
    );
    await _pumpQueue();
  }

  /// Pauses all active and queued tasks without pumping between each one.
  Future<void> pauseAll() async {
    _suspended = true;
    final service = ref.read(snarfServiceProvider);
    for (final task in [...state.tasks]) {
      if (task.status != DownloadStatus.downloading &&
          task.status != DownloadStatus.queued) {
        continue;
      }
      await service.cancel(task.id);
      _running.remove(task.id);
      _patch(
        task.id,
        (item) => item.copyWith(
          status: DownloadStatus.paused,
          speedText: null,
          etaSeconds: null,
        ),
      );
    }
    _suspended = false;
    await _pumpQueue();
  }

  Future<void> resumeAll() async {
    for (final task in [...state.tasks]) {
      if (task.status != DownloadStatus.paused) continue;
      _notBefore.remove(task.id);
      _patch(
        task.id,
        (item) =>
            item.copyWith(status: DownloadStatus.queued, errorMessage: null),
      );
    }
    await _pumpQueue();
  }

  /// Removes completed entries from the queue; the files stay on disk.
  Future<void> clearCompleted() async {
    state = state.copyWith(
      tasks: state.tasks
          .where((task) => task.status != DownloadStatus.completed)
          .toList(),
    );
    await _save();
    await _pumpQueue();
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    final tasks = [...state.tasks];
    if (oldIndex < 0 || oldIndex >= tasks.length) return;
    // The caller passes an index already adjusted for the removal of the
    // dragged item, matching ReorderableListView.onReorderItem.
    final target = newIndex.clamp(0, tasks.length - 1);
    if (target == oldIndex) return;
    final task = tasks.removeAt(oldIndex);
    tasks.insert(target, task);
    state = state.copyWith(tasks: tasks);
    await _save();
  }

  /// Moves a saved-for-later task back into the active queue.
  Future<void> queueSaved(String taskId) async {
    _patch(taskId, (task) => task.copyWith(saved: false));
    await _pumpQueue();
  }

  /// Schedules a queued task to start at [scheduledAt].
  /// "My design decision (not in M3)": scheduled tasks are held out of the
  /// queue until their time arrives; the queue is re-pumped at that moment.
  Future<void> schedule(String taskId, DateTime scheduledAt) async {
    _patch(taskId, (task) => task.copyWith(scheduledAt: scheduledAt));
    await _save();
    final delay = scheduledAt.difference(DateTime.now());
    if (delay > Duration.zero) _armScheduleTimer(taskId, delay);
  }

  /// Removes the schedule from a task so it starts immediately.
  Future<void> unschedule(String taskId) async {
    _scheduleTimers.remove(taskId)?.cancel();
    _patch(taskId, (task) => task.copyWith(scheduledAt: null));
    await _save();
    await _pumpQueue();
  }

  /// Updates the library entry after a file has been renamed on disk.
  Future<void> rename(String taskId, String title, String newPath) async {
    _patch(taskId, (item) => item.copyWith(title: title, filePath: newPath));
  }

  Future<void> delete(String taskId) async {
    final task = _task(taskId);
    if (task == null) return;
    await ref.read(snarfServiceProvider).cancel(taskId);
    _running.remove(taskId);
    // Remove from the UI immediately; file I/O follows in the background.
    state = state.copyWith(
      tasks: state.tasks.where((item) => item.id != taskId).toList(),
    );
    await _save();
    if (task.filePath != null) {
      unawaited(_deleteFiles(task.filePath!));
    }
    await _pumpQueue();
  }

  Future<void> _deleteFiles(String filePath) async {
    for (final path in [filePath, '$filePath.part']) {
      try {
        final file = File(path);
        if (await file.exists()) await file.delete();
      } on Object {
        // A missing or locked file should not block removal from the list.
      }
    }
  }

  Future<void> restore(DownloadTask task, int index) async {
    final tasks = [...state.tasks];
    tasks.insert(index.clamp(0, tasks.length), task);
    state = state.copyWith(tasks: tasks);
    await _save();
  }

  /// Replaces search history from a restored backup.
  Future<void> restoreSearchHistory(Iterable<String> history) async {
    state = state.copyWith(searchHistory: history.toList());
    await _save();
  }

  /// Replaces the entire queue with a restored backup. In-flight downloads
  /// are cancelled first so their progress events cannot mutate stale tasks.
  Future<void> restoreAll(Iterable<DownloadTask> tasks) async {
    for (final id in [..._running]) {
      await ref.read(snarfServiceProvider).cancel(id);
    }
    _running.clear();
    _notBefore.clear();
    state = state.copyWith(tasks: tasks.toList());
    await _save();
  }

  // ------------------------------------------------------------------
  // Helpers
  // ------------------------------------------------------------------

  DownloadTask? _task(String id) {
    for (final task in state.tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  Future<void> _notifySuccess(
    String title,
    String filePath, {
    String? taskId,
  }) async {
    if (!ref.read(settingsProvider).notifications) return;
    final l10n = ref.read(appLocalizationsProvider);
    await ref
        .read(notificationServiceProvider)
        .notifySuccess(
          title,
          l10n.savedTo(filePath.split(RegExp(r'[\\/]')).last),
          subtitle: l10n.downloadCompleteNotification,
          taskId: taskId,
        );
  }

  Future<void> _notifyFailure(
    String title,
    String message, {
    String? taskId,
  }) async {
    if (!ref.read(settingsProvider).notifications) return;
    await ref
        .read(notificationServiceProvider)
        .notifyFailure(
          title,
          message,
          subtitle: ref
              .read(appLocalizationsProvider)
              .downloadFailedNotification,
          taskId: taskId,
        );
  }

  void _patch(String taskId, DownloadTask Function(DownloadTask) change) {
    state = state.copyWith(
      tasks: state.tasks
          .map((task) => task.id == taskId ? change(task) : task)
          .toList(),
    );
    unawaited(_save());
  }

  void _setError(String message) {
    if (ref.mounted) state = state.copyWith(error: message);
  }

  String _safeFileName(String title) {
    return title.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
  }

  /// Appends a numeric bytes/sec sample, ignoring non-numeric values, keeping
  /// only the most recent [_maxSpeedSamples] points for the trend sparkline.
  List<double> _appendSpeed(List<double> samples, String? speedText) {
    final value = speedText == null ? null : double.tryParse(speedText.trim());
    if (value == null) return samples;
    const maxSamples = 60;
    final next = [...samples, value];
    return next.length <= maxSamples
        ? next
        : next.sublist(next.length - maxSamples);
  }
}
