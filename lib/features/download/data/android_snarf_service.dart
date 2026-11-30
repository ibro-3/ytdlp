import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import 'direct_download_service.dart';
import 'download_config.dart';
import 'download_log_service.dart';
import 'download_task.dart';
import 'video_info.dart';
import 'yt_dlp_args.dart';
import 'yt_dlp_service.dart';

/// Android implementation backed by youtubedl-android's bundled CPython,
/// yt-dlp, ffmpeg and aria2c. If the native engine cannot initialize (for
/// example on an unsupported ABI), every call falls back to the pure-Dart
/// direct-URL downloader so the app remains usable.
class AndroidSnarfService implements SnarfService {
  AndroidSnarfService({DownloadLogService? logService})
    : _logService = logService ?? DownloadLogService();

  static const _method = MethodChannel('com.ibro3.snarf/engine');
  static const _events = EventChannel('com.ibro3.snarf/progress');

  final DownloadLogService _logService;
  final DirectDownloadService _fallback = DirectDownloadService();
  bool? _available;

  Future<bool> get _ready async {
    final cached = _available;
    if (cached != null) return cached;
    try {
      final ok = await _method.invokeMethod<bool>('available') ?? false;
      _available = ok;
    } on Object {
      _available = false;
    }
    return _available!;
  }

  @override
  Future<String?> resolveBinary(String configuredPath) async {
    if (await _ready) return 'bundled native engine';
    return _fallback.resolveBinary(configuredPath);
  }

  @override
  Future<VideoInfo> inspect(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    if (!await _ready) {
      return _fallback.inspect(url, binaryPath: binaryPath, config: config);
    }
    final json = await _method.invokeMethod<String>('inspect', {
      'url': url.trim(),
      'commands': config == null
          ? null
          : [
              '--no-playlist',
              '--dump-single-json',
              '--no-warnings',
              ...YtdlpArgs.inspectExtras(config),
              '--',
            ],
    });
    return YtdlpJsonParser.parse(json ?? '');
  }

  @override
  Future<VideoInfo> inspectWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspect(url, binaryPath: binaryPath, config: config);

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    if (!await _ready) {
      return _fallback.inspectPlaylist(
        url,
        binaryPath: binaryPath,
        config: config,
      );
    }
    final json = await _method.invokeMethod<String>('inspectPlaylist', {
      'url': url.trim(),
      'commands': config == null
          ? null
          : [
              '--flat-playlist',
              '--dump-single-json',
              '--no-warnings',
              ...YtdlpArgs.inspectExtras(config),
              '--',
            ],
    });
    return YtdlpJsonParser.parsePlaylist(json ?? '');
  }

  @override
  Future<PlaylistInfo> inspectPlaylistWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspectPlaylist(url, binaryPath: binaryPath, config: config);

  @override
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    if (!await _ready) {
      throw const UnsupportedSiteException();
    }
    final commands = [
      '--no-warnings',
      '--dump-json',
      ...YtdlpArgs.inspectExtras(config ?? DownloadConfig.fallback),
      '--',
    ];
    final raw = await _method.invokeMethod<String>('search', {
      'url': searchUrl,
      'commands': commands,
    });
    return YtdlpJsonParser.parseMany(raw ?? '');
  }

  @override
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async {
    if (!await _ready) throw const UnsupportedSiteException();
    final commands = [
      ...YtdlpArgs.splitArgs(args),
      if (url != null && url.trim().isNotEmpty) '--',
    ];
    return await _method.invokeMethod<String>('runCommand', {
          'commands': commands,
          'url': url?.trim() ?? '',
        }) ??
        '';
  }

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {
    if (!await _ready) {
      yield* _fallback.download(request);
      return;
    }
    final controller = StreamController<DownloadProgress>();
    scheduleMicrotask(() => _run(request, controller));
    yield* controller.stream;
  }

  Future<void> _run(
    DownloadRequest request,
    StreamController<DownloadProgress> controller,
  ) async {
    late final StreamSubscription<dynamic> subscription;
    subscription = _events.receiveBroadcastStream().listen(
      (dynamic event) {
        if (event is! Map) return;
        final data = Map<String, Object?>.from(event);
        if (data['taskId'] != request.taskId) return;
        // yt-dlp's final PROGRESS line has no output path; the channel result
        // supplies the authoritative one below. Avoid completing twice.
        if (data['status'] == 'finished' && data['filePath'] == null) return;
        final downloaded = data['downloadedBytes'] as int?;
        final total = data['totalBytes'] as int?;
        final percent = data['percent'] as num?;
        final progress =
            percent?.toDouble() ??
            (downloaded != null && total != null && total > 0
                ? (downloaded / total).clamp(0.0, 1.0)
                : 0.0);
        controller.add(
          DownloadProgress(
            taskId: request.taskId,
            progress: progress,
            bytesDownloaded: downloaded,
            totalBytes: total,
            speedText: data['speedText'] as String?,
            etaSeconds: (data['etaSeconds'] as num?)?.toDouble(),
            isFinished: data['status'] == 'finished',
          ),
        );
      },
      onError: (Object error) {
        if (!controller.isClosed) controller.addError(error);
      },
    );

    try {
      final path = await _method.invokeMethod<String>('download', {
        'taskId': request.taskId,
        'url': request.url,
        'formatId': request.formatId,
        'outputDirectory': request.outputDirectory,
        'fileNameTemplate': request.fileNameTemplate,
        'useAria2c': request.useAria2c,
        'commands': request.commands ?? YtdlpArgs.download(request),
      });
      if (!controller.isClosed) {
        controller.add(
          DownloadProgress(
            taskId: request.taskId,
            progress: 1,
            isFinished: true,
            filePath: path,
          ),
        );
      }
      await _persistLog(request);
    } catch (error) {
      await _persistLog(request, force: true);
      if (!controller.isClosed) controller.addError(error);
    } finally {
      await subscription.cancel();
      await controller.close();
    }
  }

  Future<void> _persistLog(
    DownloadRequest request, {
    bool force = false,
  }) async {
    if (!request.logDownloads && !force) return;
    try {
      final log = await _method.invokeMethod<String>('readLog', {
        'taskId': request.taskId,
      });
      if (log != null) {
        await _logService.write(request.taskId, log);
      }
    } on Object {
      // Logs are best-effort; a missing channel must not break the download.
    }
  }

  @override
  Future<void> cancel(String taskId) async {
    await _fallback.cancel(taskId);
    if (await _ready) {
      await _method.invokeMethod<void>('cancel', {'taskId': taskId});
    }
  }

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async {
    if (!await _ready) return _fallback.updateBinary(binaryPath);
    await _method.invokeMethod<void>('update');
    return ProcessResult(0, 0, '', '');
  }
}
