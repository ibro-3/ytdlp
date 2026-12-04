import 'package:freezed_annotation/freezed_annotation.dart';

import 'download_config.dart';

part 'download_task.freezed.dart';
part 'download_task.g.dart';

/// Lifecycle of a download. Persisted as its `@JsonValue` string.
enum DownloadStatus {
  @JsonValue('queued')
  queued,
  @JsonValue('downloading')
  downloading,
  @JsonValue('paused')
  paused,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('canceled')
  canceled,
}

/// One download, either in progress or finished.
@freezed
abstract class DownloadTask with _$DownloadTask {
  const factory DownloadTask({
    required String id,
    required String url,
    required String title,
    required String formatId,
    String? formatLabel,
    String? formatExtension,
    String? formatTier,
    required DownloadStatus status,
    required DateTime createdAt,
    @Default(0.0) double progress,
    String? thumbnailUrl,
    String? playlistId,
    String? playlistTitle,
    int? playlistIndex,

    /// Number of automatic retry attempts already made.
    @Default(0) int attempt,
    int? bytesDownloaded,
    int? totalBytes,
    String? speedText,

    /// Recent download speed samples in bytes/second for a trend sparkline.
    /// Capped at 60 samples.
    @Default(<double>[]) List<double> speedSamples,
    double? etaSeconds,
    String? filePath,
    String? errorMessage,

    /// Extra yt-dlp arguments from the format picker (Phase 1).
    @Default('') String extraArgs,

    /// Scheduled start time (Phase 1 - scheduling feature).
    DateTime? scheduledAt,

    /// Filename template override (Phase 1 - filename template feature).
    @Default('') String filenameTemplate,

    /// Full per-download configuration snapshot. Null for legacy tasks.
    DownloadConfig? config,

    /// Saved for later (ytdlnis "Saved Downloads").
    @Default(false) bool saved,

    /// Related download created by "also download as audio".
    String? companionTaskId,
  }) = _DownloadTask;

  factory DownloadTask.fromJson(Map<String, Object?> json) =>
      _$DownloadTaskFromJson(json);
}

/// A single progress event emitted by yt-dlp.
@freezed
abstract class DownloadProgress with _$DownloadProgress {
  const factory DownloadProgress({
    required String taskId,
    required double progress,
    int? bytesDownloaded,
    int? totalBytes,
    String? speedText,
    double? etaSeconds,
    @Default(false) bool isFinished,
    String? filePath,
  }) = _DownloadProgress;
}
