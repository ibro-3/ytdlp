import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

/// A saved yt-dlp argument template.
@freezed
abstract class CommandTemplate with _$CommandTemplate {
  const factory CommandTemplate({
    @Default('') String id,
    @Default('') String label,
    @Default('') String args,
    required int createdAt,
    required int updatedAt,
  }) = _CommandTemplate;

  factory CommandTemplate.fromJson(Map<String, Object?> json) =>
      _$CommandTemplateFromJson(json);
}

/// Post-processing options applied to media files. These are the defaults for
/// a new download; the download card can override each one for a single item.
@freezed
abstract class ProcessingSettings with _$ProcessingSettings {
  const factory ProcessingSettings({
    @Default(false) bool embedMetadata,
    @Default(false) bool writeDescription,
    @Default(false) bool writeInfoJson,
    @Default(false) bool splitChapters,
    @Default(false) bool mtime,
    @Default(false) bool embedSubs,
    @Default(false) bool writeSubs,
    @Default(false) bool writeAutoSubs,
    @Default('') String subLangs,
    @Default('vtt') String subFormat,
    @Default(false) bool embedThumbnail,
    @Default(false) bool writeThumbnail,
    @Default('') String thumbnailFormat,
    @Default(false) bool addChapters,
    @Default('') String downloadSections,
    @Default(false) bool forceKeyframesAtCuts,
    @Default('') String crop,
    @Default(false) bool liveFromStart,
    @Default(false) bool waitForVideo,
    @Default(5) int waitForVideoMinutes,
    @Default(10) int waitForVideoMaxMinutes,
    @Default(false) bool sponsorBlock,
    @Default('') String sponsorBlockCategories,
    @Default('') String sponsorBlockApi,
    @Default('') String audioFormat,
    @Default(0) int audioBitrate,
    @Default('') String videoFormat,
    @Default('') String container,
    @Default(false) bool remuxOnly,
    @Default(false) bool alsoDownloadAudio,
  }) = _ProcessingSettings;

  factory ProcessingSettings.fromJson(Map<String, Object?> json) =>
      _$ProcessingSettingsFromJson(json);
}

/// Network and authentication options passed through to yt-dlp.
@freezed
abstract class NetworkSettings with _$NetworkSettings {
  const factory NetworkSettings({
    @Default(false) bool useCookies,
    @Default('') String cookiesPath,
    @Default('') String cookiesFromBrowser,
    @Default('') String username,
    @Default('') String password,
    @Default('') String videoPassword,
    @Default('') String extractorArgs,
    @Default('') String proxy,
    @Default('') String userAgent,
    @Default('') String headers,
    @Default('') String limitRate,
    @Default('') String bufferSize,
    @Default(0) int socketTimeout,
    @Default(0) int concurrentFragments,
    @Default(0) int sleepInterval,
    @Default(0) int maxSleepInterval,
    @Default(0) int maxDownloads,
    @Default(false) bool forceIpv4,
    @Default(false) bool geoBypass,
    @Default('') String matchFilters,
    @Default('') String playlistItems,
  }) = _NetworkSettings;

  factory NetworkSettings.fromJson(Map<String, Object?> json) =>
      _$NetworkSettingsFromJson(json);
}

/// Manager behaviour: duplicates, logging, delays and the active window.
@freezed
abstract class BehaviorSettings with _$BehaviorSettings {
  const factory BehaviorSettings({
    /// off | urlType | fullConfig | archive
    @Default('urlType') String duplicateMode,
    @Default('') String archivePath,
    @Default(false) bool logDownloads,
    @Default(0) int delayMinSeconds,
    @Default(0) int delayMaxSeconds,
    @Default(false) bool scheduleWindow,
    @Default('') String windowStart,
    @Default('') String windowEnd,
    @Default(false) bool meteredNetworkGuard,
    @Default(false) bool abortOnError,
    @Default(true) bool overwrites,
    @Default('') String cleanupCadence,
    @Default('video') String preferredDownloadType,
    @Default(false) bool rememberDownloadType,
    @Default(true) bool showDownloadCard,
    @Default(false) bool checkClipboard,
    @Default('youtube') String preferredSearchEngine,
    @Default(10) int searchCount,
    @Default(false) bool hideThumbnails,
    @Default('share') String quickAction,

    /// Visible sections of the download card; empty means all.
    @Default(<String>[]) List<String> downloadCardSections,
  }) = _BehaviorSettings;

  factory BehaviorSettings.fromJson(Map<String, Object?> json) =>
      _$BehaviorSettingsFromJson(json);
}

/// Format-list presentation preferences.
@freezed
abstract class FormatSettings with _$FormatSettings {
  const factory FormatSettings({
    /// size | container | codec | id
    @Default('size') String formatOrder,

    /// all | suggested | smallestPerResolution
    @Default('all') String formatFilter,
    @Default(false) bool updateFormatsOnOpen,
  }) = _FormatSettings;

  factory FormatSettings.fromJson(Map<String, Object?> json) =>
      _$FormatSettingsFromJson(json);
}

/// Component update preferences.
@freezed
abstract class UpdatingSettings with _$UpdatingSettings {
  const factory UpdatingSettings({
    /// stable | nightly | master
    @Default('stable') String updateChannel,
    @Default(false) bool autoUpdate,
    @Default(false) bool updateWhileDownloading,
    @Default(false) bool includePrerelease,
    @JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson)
    @Default(<UpdateChannel>[])
    List<UpdateChannel> customChannels,
  }) = _UpdatingSettings;

  factory UpdatingSettings.fromJson(Map<String, Object?> json) =>
      _$UpdatingSettingsFromJson(json);
}

/// A user-defined yt-dlp release repository (fork/nightly mirror).
@freezed
abstract class UpdateChannel with _$UpdateChannel {
  const factory UpdateChannel({required String name, required String repo}) =
      _UpdateChannel;

  factory UpdateChannel.fromJson(Map<String, Object?> json) =>
      _$UpdateChannelFromJson(json);
}

/// User preferences, persisted as JSON in the app support directory.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    /// Empty means auto-detect (bundled `bin/yt-dlp`, then PATH).
    @Default('') String ytDlpPath,
    @Default('') String ffmpegPath,
    @Default('') String aria2cPath,

    /// Opt-in: aria2c gives coarse progress and is skipped for fragmented
    /// formats, so the native downloader stays the default.
    @Default(false) bool useAria2c,
    @Default('') String outputDirectory,
    @Default('system') String themeMode,
    @Default('standard') String contrastLevel,

    /// UI language code, or 'system' to follow the platform locale.
    @Default('system') String locale,
    @Default(true) bool dynamicColor,

    /// Download manager settings. Defaults are design decisions (not M3).
    @Default(true) bool autoRetry,
    @Default(2) int maxRetries,
    @Default(1) int maxConcurrent,
    @Default(true) bool notifications,

    /// Filename template for yt-dlp's --output-template.
    @Default('%(title)s.%(ext)s') String filenameTemplate,

    /// Quick download mode: skip inspection, use best format.
    @Default(false) bool quickDownloadMode,

    /// Incognito mode: don't save history.
    @Default(false) bool incognitoMode,

    /// Navigation destination order (empty = default).
    @Default(<String>[]) List<String> navOrder,

    /// Library layout: 0=list, 1=grid, 2=compact.
    @Default(1) int libraryLayout,

    /// Adaptive pane preferences. From M3 (layout.md): supporting-pane widths
    /// snap to 360dp (expanded) / 412dp (large) and resize preferences persist.
    /// `null` means "use the breakpoint default".
    /// "My design decision (not in M3)": fully collapsing a pane is allowed.
    double? supportingPaneWidth,
    @Default(false) bool supportingPaneCollapsed,

    /// "My design decision (not in M3)": `auto` follows the width breakpoint
    /// (expanded rail at 1600dp+); `collapsed` and `expanded` override it.
    /// The expanded rail replaces the deprecated navigation drawer in M3
    /// Expressive (components/navigation.md).
    @Default('auto') String railMode,

    /// "My design decision (not in M3)": opt in to a side-sheet format picker
    /// on large/extra-large windows. Off keeps the bottom-sheet design decision
    /// documented in the README.
    @Default(false) bool sideSheetFormatPicker,

    /// Saved command templates.
    @JsonKey(
      fromJson: _commandTemplatesFromJson,
      toJson: _commandTemplatesToJson,
    )
    @Default(<CommandTemplate>[])
    List<CommandTemplate> commandTemplates,

    /// Automatic weekly backups.
    @Default(false) bool autoBackup,

    /// Saved cookies files (Netscape format) used by yt-dlp.
    @JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson)
    @Default(<CookieProfile>[])
    List<CookieProfile> cookies,

    /// Grouped option defaults. Nested keys are absent in older backups and
    /// are filled from these defaults by the generated JSON decoder.
    @JsonKey(fromJson: _processingFromJson, toJson: _toJson)
    @Default(ProcessingSettings())
    ProcessingSettings processing,
    @JsonKey(fromJson: _networkFromJson, toJson: _toJson)
    @Default(NetworkSettings())
    NetworkSettings network,
    @JsonKey(fromJson: _behaviorFromJson, toJson: _toJson)
    @Default(BehaviorSettings())
    BehaviorSettings behavior,
    @JsonKey(fromJson: _formatFromJson, toJson: _toJson)
    @Default(FormatSettings())
    FormatSettings format,
    @JsonKey(fromJson: _updatingFromJson, toJson: _toJson)
    @Default(UpdatingSettings())
    UpdatingSettings updating,

    /// "My design decision (not in M3)": built-in PO token provider
    /// generates YouTube PO tokens via a local server before each download.
    @Default(false) bool poTokenEnabled,
    @Default(0) int poTokenPort,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, Object?> json) =>
      _$AppSettingsFromJson(json);
}

/// A named Netscape-format cookies file stored in the app support directory.
@freezed
abstract class CookieProfile with _$CookieProfile {
  const factory CookieProfile({
    required String id,
    required String name,
    required String fileName,
    required int createdAt,
    @Default('') String userAgent,
  }) = _CookieProfile;

  factory CookieProfile.fromJson(Map<String, Object?> json) =>
      _$CookieProfileFromJson(json);
}

Map<String, Object?> _toJson(Object? value) => value == null
    ? <String, Object?>{}
    : (value as dynamic).toJson() as Map<String, Object?>;

ProcessingSettings _processingFromJson(Object? json) => json is Map
    ? ProcessingSettings.fromJson(json.cast<String, Object?>())
    : const ProcessingSettings();

NetworkSettings _networkFromJson(Object? json) => json is Map
    ? NetworkSettings.fromJson(json.cast<String, Object?>())
    : const NetworkSettings();

BehaviorSettings _behaviorFromJson(Object? json) => json is Map
    ? BehaviorSettings.fromJson(json.cast<String, Object?>())
    : const BehaviorSettings();

FormatSettings _formatFromJson(Object? json) => json is Map
    ? FormatSettings.fromJson(json.cast<String, Object?>())
    : const FormatSettings();

UpdatingSettings _updatingFromJson(Object? json) => json is Map
    ? UpdatingSettings.fromJson(json.cast<String, Object?>())
    : const UpdatingSettings();

List<CommandTemplate> _commandTemplatesFromJson(Object? json) {
  if (json is! List) return const <CommandTemplate>[];
  return json
      .whereType<Map<String, Object?>>()
      .map((e) => CommandTemplate.fromJson(e))
      .toList();
}

List<Map<String, Object?>> _commandTemplatesToJson(
  List<CommandTemplate> templates,
) => templates.map((t) => t.toJson()).toList();

List<UpdateChannel> _updateChannelsFromJson(Object? json) {
  if (json is! List) return const <UpdateChannel>[];
  return json
      .whereType<Map<String, Object?>>()
      .map((e) => UpdateChannel.fromJson(e))
      .toList();
}

List<Map<String, Object?>> _updateChannelsToJson(
  List<UpdateChannel> channels,
) => channels.map((c) => c.toJson()).toList();

List<CookieProfile> _cookieProfilesFromJson(Object? json) {
  if (json is! List) return const <CookieProfile>[];
  return json
      .whereType<Map<String, Object?>>()
      .map((e) => CookieProfile.fromJson(e))
      .toList();
}

List<Map<String, Object?>> _cookieProfilesToJson(List<CookieProfile> cookies) =>
    cookies.map((c) => c.toJson()).toList();

extension AppSettingsX on AppSettings {
  ThemeMode get themeModeEnum => switch (themeMode) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  /// Null means "follow the system locale" (MaterialApp resolves it).
  Locale? get appLocale => switch (locale) {
    'en' => const Locale('en'),
    'es' => const Locale('es'),
    _ => null,
  };

  /// Resolved cookie file path, or an empty string when cookies are off.
  String get activeCookiesPath {
    if (!network.useCookies || network.cookiesPath.isEmpty) return '';
    return network.cookiesPath;
  }
}
