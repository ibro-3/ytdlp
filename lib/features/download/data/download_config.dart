import 'package:freezed_annotation/freezed_annotation.dart';

import '../../settings/data/app_settings.dart';

part 'download_config.freezed.dart';
part 'download_config.g.dart';

/// The full configuration of one download.
///
/// A task stores a snapshot of its settings so that changing a global setting
/// later cannot silently alter a queued (or retried) download. The download
/// sheet starts from `DownloadConfig.fromSettings` and edits this object.
@freezed
abstract class DownloadConfig with _$DownloadConfig {
  const factory DownloadConfig({
    /// audio | video | command
    @Default('video') String type,

    /// Full yt-dlp selector, or the id of a picked format.
    @Default('') String formatId,
    @Default('') String audioFormatId,
    @Default('') String container,
    @Default('') String title,
    @Default('') String author,
    @Default('') String filenameTemplate,
    @Default(false) bool incognito,

    /// Extra raw yt-dlp arguments and command templates (their args are
    /// appended to this string when the download is created).
    @Default('') String extraArgs,

    required ProcessingSettings processing,
    required NetworkSettings network,
    @Default(BehaviorSettings()) BehaviorSettings behavior,
  }) = _DownloadConfig;

  factory DownloadConfig.fromJson(Map<String, Object?> json) =>
      _$DownloadConfigFromJson(json);

  static const fallback = DownloadConfig(
    processing: ProcessingSettings(),
    network: NetworkSettings(),
  );

  /// Snapshot of the current global defaults.
  static DownloadConfig fromSettings(AppSettings settings) => DownloadConfig(
    type: settings.behavior.preferredDownloadType,
    filenameTemplate: settings.filenameTemplate,
    incognito: settings.incognitoMode,
    processing: settings.processing,
    network: settings.network.copyWith(
      cookiesPath: settings.network.useCookies
          ? settings.network.cookiesPath
          : '',
    ),
    behavior: settings.behavior,
  );
}

extension DownloadConfigX on DownloadConfig {
  /// Effective format selector: the config override wins over the task's
  /// format (which is itself persisted so retries stay stable).
  String effectiveFormat(String taskFormatId) =>
      formatId.trim().isEmpty ? taskFormatId : formatId.trim();
}
