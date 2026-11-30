import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../l10n/app_localizations.dart';

part 'video_info.freezed.dart';
part 'video_info.g.dart';

/// A single selectable yt-dlp format.
@freezed
abstract class FormatOption with _$FormatOption {
  const FormatOption._();

  const factory FormatOption({
    required String id,
    required String label,
    required String extension,
    required String tier,
    int? height,
    int? width,
    int? fps,
    String? vcodec,
    String? acodec,
    int? bitrateKbps,
    String? note,
    bool? hasVideo,
    bool? hasAudio,
    int? fileSizeBytes,
  }) = _FormatOption;

  factory FormatOption.fromJson(Map<String, Object?> json) =>
      _$FormatOptionFromJson(json);

  bool get isAudioOnly => hasVideo == false && hasAudio == true;

  bool get isVideoOnly => hasVideo == true && hasAudio == false;
}

/// One entry in a flat-playlist inspection.
@freezed
abstract class PlaylistEntry with _$PlaylistEntry {
  const factory PlaylistEntry({
    required String id,
    required String title,
    required String url,
    double? durationSeconds,
    String? thumbnailUrl,
  }) = _PlaylistEntry;

  factory PlaylistEntry.fromJson(Map<String, Object?> json) =>
      _$PlaylistEntryFromJson(json);
}

/// Metadata returned by `yt-dlp --dump-single-json --flat-playlist`.
@freezed
abstract class PlaylistInfo with _$PlaylistInfo {
  const factory PlaylistInfo({
    required String id,
    required String title,
    required List<PlaylistEntry> entries,

    /// Source URL, retained so a routed picker can be deep-linked.
    String? url,

    /// "My design decision (not in M3)": entries yt-dlp could not fully
    /// resolve (null or missing URL) so the user can retry them.
    @Default(<PlaylistEntry>[]) List<PlaylistEntry> failedEntries,
  }) = _PlaylistInfo;

  factory PlaylistInfo.fromJson(Map<String, Object?> json) =>
      _$PlaylistInfoFromJson(json);
}

/// Metadata returned by `yt-dlp --dump-single-json`.
@freezed
abstract class VideoInfo with _$VideoInfo {
  const factory VideoInfo({
    required String id,
    required String title,
    String? channel,
    String? thumbnailUrl,
    String? webUrl,
    double? durationSeconds,
    required List<FormatOption> formats,
  }) = _VideoInfo;

  factory VideoInfo.fromJson(Map<String, Object?> json) =>
      _$VideoInfoFromJson(json);
}

/// Converts raw yt-dlp JSON output into app models.
///
/// Kept pure so it can be tested without invoking the binary.
abstract final class YtdlpJsonParser {
  static AppLocalizations _l10n(AppLocalizations? l10n) =>
      l10n ?? lookupAppLocalizations(const Locale('en'));

  static VideoInfo parse(String rawJson, {AppLocalizations? l10n}) {
    final strings = _l10n(l10n);
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException(strings.invalidJsonResponse);
    }
    final formats = _parseFormats(decoded, strings);
    return VideoInfo(
      id: (decoded['id'] as String?) ?? '',
      title: (decoded['title'] as String?) ?? strings.untitledVideo,
      channel: decoded['channel'] as String? ?? decoded['uploader'] as String?,
      thumbnailUrl: decoded['thumbnail'] as String?,
      webUrl: decoded['webpage_url'] as String?,
      durationSeconds: (decoded['duration'] as num?)?.toDouble(),
      formats: formats,
    );
  }

  /// Parses newline-delimited JSON from `--dump-json` searches. Malformed
  /// lines are skipped so one bad result cannot discard the whole batch.
  static List<VideoInfo> parseMany(String raw, {AppLocalizations? l10n}) {
    final results = <VideoInfo>[];
    for (final line in raw.split(RegExp(r'\r?\n'))) {
      if (line.trim().isEmpty) continue;
      try {
        results.add(parse(line, l10n: l10n));
      } on Object {
        // A warning on stdout is not a result; ignore it.
      }
    }
    return results;
  }

  static PlaylistInfo parsePlaylist(String rawJson, {AppLocalizations? l10n}) {
    final strings = _l10n(l10n);
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException(strings.invalidJsonResponse);
    }
    final rawEntries = decoded['entries'];
    final entries = <PlaylistEntry>[];
    final failedEntries = <PlaylistEntry>[];
    if (rawEntries is List) {
      for (var i = 0; i < rawEntries.length; i++) {
        final entry = rawEntries[i];
        if (entry is! Map<String, dynamic>) {
          failedEntries.add(
            PlaylistEntry(
              id: 'failed_$i',
              title: strings.untitledItem,
              url: '',
            ),
          );
          continue;
        }
        final rawId = entry['id']?.toString();
        final id = rawId ?? '';
        final url = (entry['url'] as String?) ?? '';
        final title = (entry['title'] as String?) ?? strings.untitledItem;
        if (id.isEmpty || url.isEmpty) {
          failedEntries.add(
            PlaylistEntry(
              id: id.isEmpty ? 'failed_$i' : id,
              title: title,
              url: url,
              thumbnailUrl: entry['thumbnail'] as String?,
            ),
          );
          continue;
        }
        entries.add(
          PlaylistEntry(
            id: id,
            title: title,
            url: url,
            durationSeconds: (entry['duration'] as num?)?.toDouble(),
            thumbnailUrl: entry['thumbnail'] as String?,
          ),
        );
      }
    }
    return PlaylistInfo(
      id: (decoded['id'] as String?) ?? '',
      title: (decoded['title'] as String?) ?? strings.untitledPlaylist,
      entries: entries,
      url: decoded['webpage_url'] as String?,
      failedEntries: failedEntries,
    );
  }

  static List<FormatOption> _parseFormats(
    Map<String, dynamic> decoded,
    AppLocalizations strings,
  ) {
    final rawFormats = decoded['formats'];
    final formats = <FormatOption>[];
    if (rawFormats is List) {
      for (final entry in rawFormats) {
        if (entry is! Map<String, dynamic>) continue;
        final format = _parseFormat(entry, strings);
        if (format != null) formats.add(format);
      }
    }
    if (formats.isEmpty) {
      // Some extractors return no `formats` list; fall back to a best format.
      formats.add(
        FormatOption(
          id: 'best',
          label: strings.formatBest,
          extension: (decoded['ext'] as String?) ?? 'mp4',
          tier: 'best',
        ),
      );
    }
    return formats;
  }

  static FormatOption? _parseFormat(
    Map<String, dynamic> json,
    AppLocalizations strings,
  ) {
    final id = json['format_id']?.toString();
    if (id == null || id.isEmpty) return null;
    // Storyboard thumbnails are not playable video.
    if (json['ext'] == 'mhtml') return null;
    final vcodec = json['vcodec'] as String?;
    final acodec = json['acodec'] as String?;
    // A null vcodec is what yt-dlp reports for a direct media file: it is
    // still a video stream, not an audio-only format.
    final hasVideo = vcodec == null || vcodec != 'none';
    final hasAudio = acodec != null && acodec != 'none';
    if (!hasVideo && !hasAudio) return null;
    final height = (json['height'] as num?)?.toInt();
    final width = (json['width'] as num?)?.toInt();
    final fps = (json['fps'] as num?)?.toInt();
    final size = (json['filesize'] ?? json['filesize_approx']) as num?;
    final bitrate = (json['tbr'] ?? json['bitrate'] ?? json['abr']) as num?;

    String label;
    String tier;
    if (height != null && hasVideo) {
      label = '${height}p';
      tier = 'video';
    } else if (!hasVideo && hasAudio) {
      label = strings.formatAudio;
      tier = 'audio';
    } else {
      label = strings.formatBest;
      tier = 'best';
    }

    return FormatOption(
      id: id,
      label: label,
      extension: (json['ext'] as String?) ?? 'mp4',
      tier: tier,
      height: height,
      width: width,
      fps: fps,
      vcodec: vcodec == 'none' ? null : vcodec,
      acodec: acodec == 'none' ? null : acodec,
      bitrateKbps: bitrate?.round(),
      note: json['format_note'] as String?,
      hasVideo: hasVideo,
      hasAudio: hasAudio,
      fileSizeBytes: size?.toInt(),
    );
  }
}
