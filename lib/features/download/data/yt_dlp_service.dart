import 'dart:io';

import 'download_config.dart';
import 'download_task.dart';
import 'video_info.dart';

/// Everything the download feature needs from the yt-dlp engine.
///
/// Desktop implements this with `dart:io` processes; a future mobile
/// implementation can use a platform channel without touching the UI layer.
abstract interface class SnarfService {
  /// Fetch metadata and the list of available formats.
  Future<VideoInfo> inspect(String url, {required String binaryPath});

  /// Same as [inspect] with authentication/network options applied. The
  /// default keeps simple test doubles and the direct-URL fallback working.
  Future<VideoInfo> inspectWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspect(url, binaryPath: binaryPath);

  /// Fetch playlist metadata and its entries without fetching every video.
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
  });

  /// Same as [inspectPlaylist] with network options applied.
  Future<PlaylistInfo> inspectPlaylistWithConfig(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) => inspectPlaylist(url, binaryPath: binaryPath);

  /// Runs a yt-dlp search prefix (`ytsearchN:…`) and returns one [VideoInfo]
  /// per result. Engines without extraction support return no results.
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async => const <VideoInfo>[];

  /// Start a download and emit progress events until it finishes or fails.
  Stream<DownloadProgress> download(DownloadRequest request);

  /// Runs a user-authored yt-dlp command (arguments without the URL) and
  /// returns the combined output. The URL is always passed after `--`.
  Future<String> runCommand(
    String args, {
    String? url,
    String? binaryPath,
  }) async => throw const UnsupportedSiteException();

  /// Kill a running download.
  Future<void> cancel(String taskId);

  /// Find a usable yt-dlp executable, preferring [configuredPath].
  Future<String?> resolveBinary(String configuredPath);

  /// Run `yt-dlp -U` to self-update the executable.
  Future<ProcessResult> updateBinary(String binaryPath);
}

/// Parameters for one download invocation.
class DownloadRequest {
  const DownloadRequest({
    required this.taskId,
    required this.url,
    required this.formatId,
    required this.outputDirectory,
    required this.binaryPath,
    this.ffmpegPath = '',
    this.aria2cPath = '',
    this.useAria2c = false,
    this.title,
    this.fileNameTemplate = '%(title)s [%(id)s].%(ext)s',
    this.extraArgs = '',
    this.poTokenPort = 0,
    this.config,
    this.downloadArchive = '',
    this.updateYtDlp = false,
    this.logDownloads = false,
    this.commands,
  });

  final String taskId;
  final String url;
  final String formatId;
  final String outputDirectory;
  final String binaryPath;
  final String ffmpegPath;

  /// Resolved aria2c executable. Empty keeps yt-dlp's native downloader.
  final String aria2cPath;

  /// Shared user preference; both engines read it so Android can enable its
  /// bundled aria2c without a filesystem path.
  final bool useAria2c;

  /// Used by the Android direct-download engine for the output filename.
  final String? title;
  final String fileNameTemplate;

  /// Extra yt-dlp arguments from the format picker (Phase 1).
  final String extraArgs;

  /// PO token server port; 0 disables it.
  final int poTokenPort;

  /// Full per-download configuration. Falls back to [DownloadConfig.fallback]
  /// for tasks created before the field existed.
  final DownloadConfig? config;

  /// Path to yt-dlp's download-archive file (duplicate prevention).
  final String downloadArchive;

  /// Add `-U` so yt-dlp self-updates immediately before downloading.
  final bool updateYtDlp;

  /// Persist raw yt-dlp output (always done on failure by the engine).
  final bool logDownloads;

  /// Pre-built argument list from [YtdlpArgs.download]. Engines use this when
  /// supplied instead of rebuilding the options themselves.
  final List<String>? commands;

  DownloadRequest copyWith({List<String>? commands}) => DownloadRequest(
    taskId: taskId,
    url: url,
    formatId: formatId,
    outputDirectory: outputDirectory,
    binaryPath: binaryPath,
    ffmpegPath: ffmpegPath,
    aria2cPath: aria2cPath,
    useAria2c: useAria2c,
    title: title,
    fileNameTemplate: fileNameTemplate,
    extraArgs: extraArgs,
    poTokenPort: poTokenPort,
    config: config,
    downloadArchive: downloadArchive,
    updateYtDlp: updateYtDlp,
    logDownloads: logDownloads,
    commands: commands ?? this.commands,
  );
}

class SnarfException implements Exception {
  const SnarfException(this.message);

  final String message;

  @override
  String toString() => 'SnarfException: $message';
}

/// Thrown by the Android direct-download engine for site URLs it cannot
/// handle. The UI translates this typed error instead of showing raw English.
class UnsupportedSiteException extends SnarfException {
  const UnsupportedSiteException() : super('Unsupported site URL');
}
