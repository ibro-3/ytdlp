import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'binary_resolver.dart';
import 'download_config.dart';
import 'download_log_service.dart';
import 'download_task.dart';
import 'progress_parser.dart';
import 'video_info.dart';
import 'yt_dlp_args.dart';
import 'yt_dlp_service.dart';

/// Desktop implementation: talks to yt-dlp as a child process.
class DesktopSnarfService implements SnarfService {
  DesktopSnarfService({DownloadLogService? logService})
    : _logService = logService ?? DownloadLogService();

  final DownloadLogService _logService;
  final Map<String, Process> _processes = {};

  @override
  Future<String?> resolveBinary(String configuredPath) async {
    return resolveTool(
      name: 'yt-dlp',
      configuredPath: configuredPath,
      siblingOf: Platform.resolvedExecutable,
    );
  }

  /// yt-dlp finds external downloaders by name on PATH. Prepend the folders
  /// holding our binaries so a bundled aria2c/ffmpeg wins over a system copy.
  Map<String, String> _environmentFor(DownloadRequest request) {
    final environment = Map<String, String>.from(Platform.environment);
    if (Platform.isWindows) return environment;
    final directories = <String>[
      binaryDirectory(request.binaryPath),
      if (request.useAria2c && request.aria2cPath.isNotEmpty)
        binaryDirectory(request.aria2cPath),
    ];
    final pathKey = environment.keys.firstWhere(
      (key) => key.toUpperCase() == 'PATH',
      orElse: () => 'PATH',
    );
    final existing = environment[pathKey] ?? '';
    environment[pathKey] = [
      ...directories.where((dir) => dir.isNotEmpty),
      existing,
    ].join(Platform.pathSeparator);
    return environment;
  }

  @override
  Future<VideoInfo> inspect(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    final result = await Process.run(
      binaryPath,
      YtdlpArgs.inspect(url, config: config),
    );
    if (result.exitCode != 0) {
      final error = (result.stderr as String).trim();
      throw SnarfException(
        error.isEmpty
            ? 'yt-dlp exited with code ${result.exitCode}.'
            : error.split(RegExp(r'\r?\n')).last,
      );
    }
    return YtdlpJsonParser.parse(result.stdout as String);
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
    final result = await Process.run(
      binaryPath,
      YtdlpArgs.inspectPlaylist(url, config: config),
    );
    if (result.exitCode != 0) {
      final error = (result.stderr as String).trim();
      throw SnarfException(
        error.isEmpty
            ? 'yt-dlp exited with code ${result.exitCode}.'
            : error.split(RegExp(r'\r?\n')).last,
      );
    }
    return YtdlpJsonParser.parsePlaylist(result.stdout as String);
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
    final result = await Process.run(
      binaryPath,
      YtdlpArgs.search(searchUrl, config: config),
    );
    if (result.exitCode != 0 && (result.stdout as String).trim().isEmpty) {
      final error = (result.stderr as String).trim();
      throw SnarfException(
        error.isEmpty
            ? 'yt-dlp exited with code ${result.exitCode}.'
            : error.split(RegExp(r'\r?\n')).last,
      );
    }
    return YtdlpJsonParser.parseMany(result.stdout as String);
  }

  @override
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async {
    final path = binaryPath ?? await resolveBinary('');
    if (path == null) throw const SnarfException('yt-dlp not found');
    final command = [
      ...YtdlpArgs.splitArgs(args),
      if (url != null && url.trim().isNotEmpty) ...['--', url.trim()],
    ];
    final result = await Process.run(path, command);
    return '${result.stdout}\n${result.stderr}'.trim();
  }

  @override
  Stream<DownloadProgress> download(DownloadRequest request) async* {
    final controller = StreamController<DownloadProgress>();
    scheduleMicrotask(() => _run(request, controller));
    yield* controller.stream;
  }

  Future<void> _run(
    DownloadRequest request,
    StreamController<DownloadProgress> controller,
  ) async {
    final args = request.commands ?? YtdlpArgs.download(request);

    try {
      final process = await Process.start(
        request.binaryPath,
        args,
        workingDirectory: request.outputDirectory,
        environment: _environmentFor(request),
      );
      _processes[request.taskId] = process;

      final stderr = StringBuffer();
      final stdoutLog = StringBuffer();
      final stderrDone = Completer<void>();
      // yt-dlp writes progress messages to stderr (the final `--print` path
      // goes to stdout), so parse both streams for PROGRESS lines.
      process.stderr
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
            (line) {
              if (line.startsWith('PROGRESS|')) {
                final progress = parseProgressLine(line, request.taskId);
                if (progress != null) controller.add(progress);
              } else {
                stderr.writeln(line);
                stdoutLog.writeln(line);
              }
            },
            onDone: () {
              if (!stderrDone.isCompleted) stderrDone.complete();
            },
            onError: (Object error) {
              if (!stderrDone.isCompleted) stderrDone.completeError(error);
            },
          );
      String? outputPath;

      await for (final line
          in process.stdout
              .transform(utf8.decoder)
              .transform(const LineSplitter())) {
        stdoutLog.writeln(line);
        if (line.startsWith('PROGRESS|')) {
          final progress = parseProgressLine(line, request.taskId);
          if (progress != null) controller.add(progress);
        } else if (line.trim().isNotEmpty &&
            !line.startsWith('[') &&
            line.contains(RegExp(r'[\\/]'))) {
          // yt-dlp's `--print after_move:filepath`; ignore stray warnings and
          // (when aria2c is enabled) any downloader chatter on stdout.
          outputPath = line.trim();
        }
      }
      final exitCode = await process.exitCode;
      await stderrDone.future;

      if (request.logDownloads || exitCode != 0) {
        await _logService.write(
          request.taskId,
          'yt-dlp ${request.url}\n${stdoutLog.toString()}\n'
          '${stderr.toString()}\nexit code: $exitCode\n',
        );
      }

      if (exitCode == 0) {
        controller.add(
          DownloadProgress(
            taskId: request.taskId,
            progress: 1,
            isFinished: true,
            filePath: outputPath,
          ),
        );
      } else {
        final message = stderr.toString().trim();
        controller.addError(
          SnarfException(
            message.isEmpty
                ? 'yt-dlp exited with code $exitCode.'
                : message.split(RegExp(r'\r?\n')).last,
          ),
        );
      }
    } catch (error) {
      if (!controller.isClosed) controller.addError(error);
    } finally {
      _processes.remove(request.taskId);
      await controller.close();
    }
  }

  @override
  Future<void> cancel(String taskId) async {
    _processes.remove(taskId)?.kill();
  }

  @override
  Future<ProcessResult> updateBinary(String binaryPath) {
    return Process.run(binaryPath, ['-U']);
  }
}
