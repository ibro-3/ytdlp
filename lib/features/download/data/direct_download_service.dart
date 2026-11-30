import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../data/video_info.dart';
import 'download_config.dart';
import 'download_task.dart';
import 'yt_dlp_service.dart';

/// Android fallback engine.
///
/// yt-dlp's standalone binaries are glibc-linked, non-PIE Linux executables
/// and cannot run on Android. This engine handles direct media URLs with
/// Dart's HTTP client and reports site URLs as unsupported with a clear
/// message. It implements the same [SnarfService] contract as the desktop
/// engine, so the state layer and UI are unchanged.
class DirectDownloadService implements SnarfService {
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

  static const _extensions = {
    'mp4',
    'webm',
    'mkv',
    'mov',
    'm4a',
    'mp3',
    'ogg',
    'wav',
  };
  static const _mimeExtensions = {
    'video/mp4': 'mp4',
    'video/webm': 'webm',
    'video/x-matroska': 'mkv',
    'audio/mpeg': 'mp3',
    'audio/mp4': 'm4a',
    'audio/ogg': 'ogg',
  };

  final Map<String, http.Client> _clients = {};

  @override
  Future<String?> resolveBinary(String configuredPath) async {
    // A non-null sentinel lets the controller proceed; no external binary is
    // actually used by this engine.
    return 'built-in direct downloader';
  }

  @override
  Future<ProcessResult> updateBinary(String binaryPath) async {
    return ProcessResult(0, 0, 'Not applicable on Android', '');
  }

  @override
  Future<VideoInfo> inspect(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !uri.hasScheme) throw const UnsupportedSiteException();
    final contentType = await _probeContentType(uri);
    final extension = _extensionFor(uri, contentType);
    if (extension == null) throw const UnsupportedSiteException();
    final headers = await _head(uri);
    final size = int.tryParse(headers?['content-length'] ?? '');

    final fileName =
        uri.pathSegments.where((s) => s.isNotEmpty).lastOrNull ?? 'video';
    final title = Uri.decodeComponent(fileName);
    return VideoInfo(
      id: fileName,
      title: title,
      channel: uri.host,
      formats: [
        FormatOption(
          id: 'direct',
          label: 'Direct',
          extension: extension,
          tier: 'best',
          fileSizeBytes: size,
        ),
      ],
    );
  }

  @override
  Future<PlaylistInfo> inspectPlaylist(
    String url, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    // The direct HTTP engine has no site extractor, so playlist enumeration
    // is desktop-only. Fail with the same clear message as site URLs.
    throw const UnsupportedSiteException();
  }

  Future<Map<String, String>?> _head(Uri uri) async {
    final client = http.Client();
    try {
      final response = await client
          .head(uri)
          .timeout(const Duration(seconds: 15));
      return response.headers;
    } on Object {
      return null;
    } finally {
      client.close();
    }
  }

  Future<String?> _probeContentType(Uri uri) async {
    final headers = await _head(uri);
    return headers?['content-type']?.split(';').first.trim().toLowerCase();
  }

  String? _extensionFor(Uri uri, String? contentType) {
    final pathExtension = uri.path.split('.').last.toLowerCase();
    if (_extensions.contains(pathExtension)) return pathExtension;
    if (contentType != null) return _mimeExtensions[contentType];
    return null;
  }

  @override
  Future<List<VideoInfo>> search(
    String searchUrl, {
    required String binaryPath,
    DownloadConfig? config,
  }) async {
    throw const UnsupportedSiteException();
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
    final client = http.Client();
    _clients[request.taskId] = client;
    try {
      final uri = Uri.parse(request.url);
      final headers = await _head(uri);
      final contentType = headers?['content-type']
          ?.split(';')
          .first
          .trim()
          .toLowerCase();
      final extension = _extensionFor(uri, contentType);
      if (extension == null) throw const UnsupportedSiteException();

      final response = await client.send(http.Request('GET', uri));
      if (response.statusCode >= 300) {
        throw SnarfException(
          'Download failed with HTTP ${response.statusCode}.',
        );
      }

      final total = int.tryParse(response.headers['content-length'] ?? '');
      final name = (request.title ?? uri.pathSegments.lastOrNull ?? 'video')
          .replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
      final file = File(
        '${request.outputDirectory}${Platform.pathSeparator}$name.$extension',
      );
      final sink = file.openWrite();
      var downloaded = 0;
      await for (final chunk in response.stream) {
        sink.add(chunk);
        downloaded += chunk.length;
        controller.add(
          DownloadProgress(
            taskId: request.taskId,
            progress: total != null && total > 0 ? downloaded / total : 0,
            bytesDownloaded: downloaded,
            totalBytes: total,
          ),
        );
      }
      await sink.close();
      controller.add(
        DownloadProgress(
          taskId: request.taskId,
          progress: 1,
          isFinished: true,
          filePath: file.path,
        ),
      );
    } catch (error) {
      if (!controller.isClosed) controller.addError(error);
    } finally {
      _clients.remove(request.taskId);
      client.close();
      await controller.close();
    }
  }

  @override
  Future<void> cancel(String taskId) async {
    _clients.remove(taskId)?.close();
  }
}
