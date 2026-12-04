import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

import '../../../core/fdroid.dart';
import 'app_settings.dart';

/// GitHub release metadata used by the update manager.
class ReleaseInfo {
  const ReleaseInfo({
    required this.tag,
    required this.name,
    required this.url,
    required this.assets,
    required this.prerelease,
    required this.publishedAt,
  });

  final String tag;
  final String name;
  final String url;
  final List<AssetInfo> assets;
  final bool prerelease;
  final DateTime? publishedAt;

  static ReleaseInfo? fromJson(Map<String, Object?> json) {
    final tag = json['tag_name'] as String?;
    if (tag == null) return null;
    final assets = <AssetInfo>[];
    final rawAssets = json['assets'];
    if (rawAssets is List) {
      for (final asset in rawAssets) {
        if (asset is! Map<String, Object?>) continue;
        final name = asset['name'] as String?;
        final url = asset['browser_download_url'] as String?;
        if (name == null || url == null) continue;
        assets.add(AssetInfo(name: name, url: url));
      }
    }
    return ReleaseInfo(
      tag: tag,
      name: (json['name'] as String?) ?? tag,
      url: (json['html_url'] as String?) ?? '',
      assets: assets,
      prerelease: json['prerelease'] as bool? ?? false,
      publishedAt: DateTime.tryParse(json['published_at'] as String? ?? ''),
    );
  }
}

class AssetInfo {
  const AssetInfo({required this.name, required this.url});

  final String name;
  final String url;
}

/// Checks GitHub releases and installs component updates.
class UpdateService {
  UpdateService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _repos = {
    'yt-dlp': 'yt-dlp/yt-dlp',
    'yt-dlp-nightly': 'yt-dlp/yt-dlp-nightly-builds',
    'yt-dlp-master': 'yt-dlp/yt-dlp-master-builds',
    'ffmpeg': 'yt-dlp/FFmpeg-Builds',
    'aria2': 'aria2/aria2',
  };

  /// Map an update channel to the repository that publishes it.
  String repoFor(
    String tool,
    String channel, [
    List<UpdateChannel> customChannels = const <UpdateChannel>[],
  ]) {
    if (tool != 'yt-dlp') return _repos[tool] ?? '';
    for (final custom in customChannels) {
      if (custom.name == channel) return custom.repo;
    }
    return switch (channel) {
      'nightly' => _repos['yt-dlp-nightly']!,
      'master' => _repos['yt-dlp-master']!,
      _ => _repos['yt-dlp']!,
    };
  }

  Future<ReleaseInfo?> latest(
    String repo, {
    bool includePrerelease = false,
  }) async {
    if (repo.isEmpty) return null;
    final uri = Uri.parse('https://api.github.com/repos/$repo/releases');
    try {
      final response = await _client.get(
        uri,
        headers: {
          'Accept': 'application/vnd.github+json',
          'User-Agent': 'snarf-flutter',
        },
      );
      if (response.statusCode != 200) return null;
      final decoded = jsonDecode(response.body);
      if (decoded is! List) return null;
      for (final item in decoded) {
        if (item is! Map<String, Object?>) continue;
        final release = ReleaseInfo.fromJson(item);
        if (release == null) continue;
        if (release.prerelease && !includePrerelease) continue;
        return release;
      }
      return null;
    } on Object {
      return null;
    }
  }

  /// Numeric version comparison that ignores release prefixes and suffixes.
  static int compare(String a, String b) {
    final left = _numbers(a);
    final right = _numbers(b);
    final length = left.length > right.length ? left.length : right.length;
    for (var i = 0; i < length; i++) {
      final l = i < left.length ? left[i] : 0;
      final r = i < right.length ? right[i] : 0;
      if (l != r) return l.compareTo(r);
    }
    return 0;
  }

  static List<int> _numbers(String version) => version
      .split(RegExp(r'[^0-9]+'))
      .where((s) => s.isNotEmpty)
      .map((s) => int.tryParse(s) ?? 0)
      .toList();

  /// Applies the channel with yt-dlp's own updater. yt-dlp resolves the
  /// matching release itself, so no binary has to be fetched by the app.
  Future<String> updateYtDlp(String path, String channel) async {
    if (kFdroid) {
      throw StateError('Runtime yt-dlp updates are disabled in F-Droid builds');
    }
    final args = switch (channel) {
      'nightly' => ['-U', '--update-to', 'nightly@latest'],
      'master' => ['-U', '--update-to', 'master@latest'],
      _ => ['-U'],
    };
    final result = await Process.run(path, args);
    if (result.exitCode != 0) {
      throw StateError((result.stderr as String).trim());
    }
    return (result.stdout as String).trim();
  }

  /// Downloads a release asset and replaces a static helper binary.
  /// Desktop only: Android's tools are packaged native libraries and cannot
  /// be swapped at runtime.
  Future<void> installAsset({
    required ReleaseInfo release,
    required String tool,
    required String destination,
  }) async {
    if (kFdroid) {
      throw StateError(
        'Runtime component updates are disabled in F-Droid builds',
      );
    }
    final asset = switch (tool) {
      'yt-dlp' =>
        release.assets
            .where((a) => a.name == 'yt-dlp' || a.name == 'yt-dlp.exe')
            .firstOrNull,
      'ffmpeg' =>
        release.assets
            .where(
              (a) =>
                  RegExp(r'ffmpeg-master-latest-linux64-gpl\.tar\.xz$')
                      .hasMatch(a.name),
            )
            .firstOrNull,
      _ =>
        release.assets
            .where((a) => RegExp(r'aria2-.*linux.*\.tar\.gz$').hasMatch(a.name))
            .firstOrNull,
    };
    if (asset == null) {
      throw StateError('No $tool asset found in ${release.tag}');
    }
    final response = await _client.get(Uri.parse(asset.url));
    if (response.statusCode != 200) {
      throw StateError('Download failed (${response.statusCode})');
    }
    final temp = Directory.systemTemp.createTempSync('snarf-update-');
    final archive = File(p.join(temp.path, asset.name));
    await archive.writeAsBytes(response.bodyBytes);
    final result = await Process.run('tar', [
      '-xf',
      archive.path,
      '-C',
      temp.path,
    ]);
    if (result.exitCode != 0) {
      throw StateError((result.stderr as String).trim());
    }
    final extracted = temp
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => p.basename(f.path) == tool)
        .firstOrNull;
    if (extracted == null) {
      throw StateError('$tool binary not found in archive');
    }
    await extracted.copy(destination);
    await Process.run('chmod', ['+x', destination]);
    temp.deleteSync(recursive: true);
  }

  /// Checks all components and returns their newest releases keyed by tool.
  Future<Map<String, ReleaseInfo?>> checkAll(AppSettings settings) async {
    if (kFdroid) {
      return {
        for (final tool in ['yt-dlp', 'ffmpeg', 'aria2']) tool: null,
      };
    }
    final channel = settings.updating.updateChannel;
    final prerelease = settings.updating.includePrerelease;
    return {
      for (final tool in ['yt-dlp', 'ffmpeg', 'aria2'])
        tool: await latest(
          repoFor(tool, channel, settings.updating.customChannels),
          includePrerelease: prerelease,
        ),
    };
  }
}
