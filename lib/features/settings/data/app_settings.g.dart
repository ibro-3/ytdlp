// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommandTemplate _$CommandTemplateFromJson(Map<String, dynamic> json) =>
    _CommandTemplate(
      id: json['id'] as String? ?? '',
      label: json['label'] as String? ?? '',
      args: json['args'] as String? ?? '',
      createdAt: (json['createdAt'] as num).toInt(),
      updatedAt: (json['updatedAt'] as num).toInt(),
    );

Map<String, dynamic> _$CommandTemplateToJson(_CommandTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'args': instance.args,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

_ProcessingSettings _$ProcessingSettingsFromJson(Map<String, dynamic> json) =>
    _ProcessingSettings(
      embedMetadata: json['embedMetadata'] as bool? ?? false,
      writeDescription: json['writeDescription'] as bool? ?? false,
      writeInfoJson: json['writeInfoJson'] as bool? ?? false,
      splitChapters: json['splitChapters'] as bool? ?? false,
      mtime: json['mtime'] as bool? ?? false,
      embedSubs: json['embedSubs'] as bool? ?? false,
      writeSubs: json['writeSubs'] as bool? ?? false,
      writeAutoSubs: json['writeAutoSubs'] as bool? ?? false,
      subLangs: json['subLangs'] as String? ?? '',
      subFormat: json['subFormat'] as String? ?? 'vtt',
      embedThumbnail: json['embedThumbnail'] as bool? ?? false,
      writeThumbnail: json['writeThumbnail'] as bool? ?? false,
      thumbnailFormat: json['thumbnailFormat'] as String? ?? '',
      addChapters: json['addChapters'] as bool? ?? false,
      downloadSections: json['downloadSections'] as String? ?? '',
      forceKeyframesAtCuts: json['forceKeyframesAtCuts'] as bool? ?? false,
      crop: json['crop'] as String? ?? '',
      liveFromStart: json['liveFromStart'] as bool? ?? false,
      waitForVideo: json['waitForVideo'] as bool? ?? false,
      waitForVideoMinutes: (json['waitForVideoMinutes'] as num?)?.toInt() ?? 5,
      waitForVideoMaxMinutes:
          (json['waitForVideoMaxMinutes'] as num?)?.toInt() ?? 10,
      sponsorBlock: json['sponsorBlock'] as bool? ?? false,
      sponsorBlockCategories: json['sponsorBlockCategories'] as String? ?? '',
      sponsorBlockApi: json['sponsorBlockApi'] as String? ?? '',
      audioFormat: json['audioFormat'] as String? ?? '',
      audioBitrate: (json['audioBitrate'] as num?)?.toInt() ?? 0,
      videoFormat: json['videoFormat'] as String? ?? '',
      container: json['container'] as String? ?? '',
      remuxOnly: json['remuxOnly'] as bool? ?? false,
      alsoDownloadAudio: json['alsoDownloadAudio'] as bool? ?? false,
    );

Map<String, dynamic> _$ProcessingSettingsToJson(_ProcessingSettings instance) =>
    <String, dynamic>{
      'embedMetadata': instance.embedMetadata,
      'writeDescription': instance.writeDescription,
      'writeInfoJson': instance.writeInfoJson,
      'splitChapters': instance.splitChapters,
      'mtime': instance.mtime,
      'embedSubs': instance.embedSubs,
      'writeSubs': instance.writeSubs,
      'writeAutoSubs': instance.writeAutoSubs,
      'subLangs': instance.subLangs,
      'subFormat': instance.subFormat,
      'embedThumbnail': instance.embedThumbnail,
      'writeThumbnail': instance.writeThumbnail,
      'thumbnailFormat': instance.thumbnailFormat,
      'addChapters': instance.addChapters,
      'downloadSections': instance.downloadSections,
      'forceKeyframesAtCuts': instance.forceKeyframesAtCuts,
      'crop': instance.crop,
      'liveFromStart': instance.liveFromStart,
      'waitForVideo': instance.waitForVideo,
      'waitForVideoMinutes': instance.waitForVideoMinutes,
      'waitForVideoMaxMinutes': instance.waitForVideoMaxMinutes,
      'sponsorBlock': instance.sponsorBlock,
      'sponsorBlockCategories': instance.sponsorBlockCategories,
      'sponsorBlockApi': instance.sponsorBlockApi,
      'audioFormat': instance.audioFormat,
      'audioBitrate': instance.audioBitrate,
      'videoFormat': instance.videoFormat,
      'container': instance.container,
      'remuxOnly': instance.remuxOnly,
      'alsoDownloadAudio': instance.alsoDownloadAudio,
    };

_NetworkSettings _$NetworkSettingsFromJson(Map<String, dynamic> json) =>
    _NetworkSettings(
      useCookies: json['useCookies'] as bool? ?? false,
      cookiesPath: json['cookiesPath'] as String? ?? '',
      cookiesFromBrowser: json['cookiesFromBrowser'] as String? ?? '',
      username: json['username'] as String? ?? '',
      password: json['password'] as String? ?? '',
      videoPassword: json['videoPassword'] as String? ?? '',
      extractorArgs: json['extractorArgs'] as String? ?? '',
      proxy: json['proxy'] as String? ?? '',
      userAgent: json['userAgent'] as String? ?? '',
      headers: json['headers'] as String? ?? '',
      limitRate: json['limitRate'] as String? ?? '',
      bufferSize: json['bufferSize'] as String? ?? '',
      socketTimeout: (json['socketTimeout'] as num?)?.toInt() ?? 0,
      concurrentFragments: (json['concurrentFragments'] as num?)?.toInt() ?? 0,
      sleepInterval: (json['sleepInterval'] as num?)?.toInt() ?? 0,
      maxSleepInterval: (json['maxSleepInterval'] as num?)?.toInt() ?? 0,
      maxDownloads: (json['maxDownloads'] as num?)?.toInt() ?? 0,
      forceIpv4: json['forceIpv4'] as bool? ?? false,
      geoBypass: json['geoBypass'] as bool? ?? false,
      matchFilters: json['matchFilters'] as String? ?? '',
      playlistItems: json['playlistItems'] as String? ?? '',
    );

Map<String, dynamic> _$NetworkSettingsToJson(_NetworkSettings instance) =>
    <String, dynamic>{
      'useCookies': instance.useCookies,
      'cookiesPath': instance.cookiesPath,
      'cookiesFromBrowser': instance.cookiesFromBrowser,
      'username': instance.username,
      'password': instance.password,
      'videoPassword': instance.videoPassword,
      'extractorArgs': instance.extractorArgs,
      'proxy': instance.proxy,
      'userAgent': instance.userAgent,
      'headers': instance.headers,
      'limitRate': instance.limitRate,
      'bufferSize': instance.bufferSize,
      'socketTimeout': instance.socketTimeout,
      'concurrentFragments': instance.concurrentFragments,
      'sleepInterval': instance.sleepInterval,
      'maxSleepInterval': instance.maxSleepInterval,
      'maxDownloads': instance.maxDownloads,
      'forceIpv4': instance.forceIpv4,
      'geoBypass': instance.geoBypass,
      'matchFilters': instance.matchFilters,
      'playlistItems': instance.playlistItems,
    };

_BehaviorSettings _$BehaviorSettingsFromJson(
  Map<String, dynamic> json,
) => _BehaviorSettings(
  duplicateMode: json['duplicateMode'] as String? ?? 'urlType',
  archivePath: json['archivePath'] as String? ?? '',
  logDownloads: json['logDownloads'] as bool? ?? false,
  delayMinSeconds: (json['delayMinSeconds'] as num?)?.toInt() ?? 0,
  delayMaxSeconds: (json['delayMaxSeconds'] as num?)?.toInt() ?? 0,
  scheduleWindow: json['scheduleWindow'] as bool? ?? false,
  windowStart: json['windowStart'] as String? ?? '',
  windowEnd: json['windowEnd'] as String? ?? '',
  meteredNetworkGuard: json['meteredNetworkGuard'] as bool? ?? false,
  abortOnError: json['abortOnError'] as bool? ?? false,
  overwrites: json['overwrites'] as bool? ?? true,
  cleanupCadence: json['cleanupCadence'] as String? ?? '',
  preferredDownloadType: json['preferredDownloadType'] as String? ?? 'video',
  rememberDownloadType: json['rememberDownloadType'] as bool? ?? false,
  showDownloadCard: json['showDownloadCard'] as bool? ?? true,
  checkClipboard: json['checkClipboard'] as bool? ?? false,
  preferredSearchEngine: json['preferredSearchEngine'] as String? ?? 'youtube',
  searchCount: (json['searchCount'] as num?)?.toInt() ?? 10,
  hideThumbnails: json['hideThumbnails'] as bool? ?? false,
  quickAction: json['quickAction'] as String? ?? 'share',
  downloadCardSections:
      (json['downloadCardSections'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$BehaviorSettingsToJson(_BehaviorSettings instance) =>
    <String, dynamic>{
      'duplicateMode': instance.duplicateMode,
      'archivePath': instance.archivePath,
      'logDownloads': instance.logDownloads,
      'delayMinSeconds': instance.delayMinSeconds,
      'delayMaxSeconds': instance.delayMaxSeconds,
      'scheduleWindow': instance.scheduleWindow,
      'windowStart': instance.windowStart,
      'windowEnd': instance.windowEnd,
      'meteredNetworkGuard': instance.meteredNetworkGuard,
      'abortOnError': instance.abortOnError,
      'overwrites': instance.overwrites,
      'cleanupCadence': instance.cleanupCadence,
      'preferredDownloadType': instance.preferredDownloadType,
      'rememberDownloadType': instance.rememberDownloadType,
      'showDownloadCard': instance.showDownloadCard,
      'checkClipboard': instance.checkClipboard,
      'preferredSearchEngine': instance.preferredSearchEngine,
      'searchCount': instance.searchCount,
      'hideThumbnails': instance.hideThumbnails,
      'quickAction': instance.quickAction,
      'downloadCardSections': instance.downloadCardSections,
    };

_FormatSettings _$FormatSettingsFromJson(Map<String, dynamic> json) =>
    _FormatSettings(
      formatOrder: json['formatOrder'] as String? ?? 'size',
      formatFilter: json['formatFilter'] as String? ?? 'all',
      updateFormatsOnOpen: json['updateFormatsOnOpen'] as bool? ?? false,
    );

Map<String, dynamic> _$FormatSettingsToJson(_FormatSettings instance) =>
    <String, dynamic>{
      'formatOrder': instance.formatOrder,
      'formatFilter': instance.formatFilter,
      'updateFormatsOnOpen': instance.updateFormatsOnOpen,
    };

_UpdatingSettings _$UpdatingSettingsFromJson(Map<String, dynamic> json) =>
    _UpdatingSettings(
      updateChannel: json['updateChannel'] as String? ?? 'stable',
      autoUpdate: json['autoUpdate'] as bool? ?? false,
      updateWhileDownloading: json['updateWhileDownloading'] as bool? ?? false,
      includePrerelease: json['includePrerelease'] as bool? ?? false,
      customChannels: json['customChannels'] == null
          ? const <UpdateChannel>[]
          : _updateChannelsFromJson(json['customChannels']),
    );

Map<String, dynamic> _$UpdatingSettingsToJson(_UpdatingSettings instance) =>
    <String, dynamic>{
      'updateChannel': instance.updateChannel,
      'autoUpdate': instance.autoUpdate,
      'updateWhileDownloading': instance.updateWhileDownloading,
      'includePrerelease': instance.includePrerelease,
      'customChannels': _updateChannelsToJson(instance.customChannels),
    };

_UpdateChannel _$UpdateChannelFromJson(Map<String, dynamic> json) =>
    _UpdateChannel(name: json['name'] as String, repo: json['repo'] as String);

Map<String, dynamic> _$UpdateChannelToJson(_UpdateChannel instance) =>
    <String, dynamic>{'name': instance.name, 'repo': instance.repo};

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  ytDlpPath: json['ytDlpPath'] as String? ?? '',
  ffmpegPath: json['ffmpegPath'] as String? ?? '',
  aria2cPath: json['aria2cPath'] as String? ?? '',
  useAria2c: json['useAria2c'] as bool? ?? false,
  outputDirectory: json['outputDirectory'] as String? ?? '',
  themeMode: json['themeMode'] as String? ?? 'system',
  contrastLevel: json['contrastLevel'] as String? ?? 'standard',
  locale: json['locale'] as String? ?? 'system',
  dynamicColor: json['dynamicColor'] as bool? ?? true,
  autoRetry: json['autoRetry'] as bool? ?? true,
  maxRetries: (json['maxRetries'] as num?)?.toInt() ?? 2,
  maxConcurrent: (json['maxConcurrent'] as num?)?.toInt() ?? 1,
  notifications: json['notifications'] as bool? ?? true,
  filenameTemplate: json['filenameTemplate'] as String? ?? '%(title)s.%(ext)s',
  quickDownloadMode: json['quickDownloadMode'] as bool? ?? false,
  incognitoMode: json['incognitoMode'] as bool? ?? false,
  navOrder:
      (json['navOrder'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  libraryLayout: (json['libraryLayout'] as num?)?.toInt() ?? 1,
  supportingPaneWidth: (json['supportingPaneWidth'] as num?)?.toDouble(),
  supportingPaneCollapsed: json['supportingPaneCollapsed'] as bool? ?? false,
  railMode: json['railMode'] as String? ?? 'auto',
  sideSheetFormatPicker: json['sideSheetFormatPicker'] as bool? ?? false,
  commandTemplates: json['commandTemplates'] == null
      ? const <CommandTemplate>[]
      : _commandTemplatesFromJson(json['commandTemplates']),
  autoBackup: json['autoBackup'] as bool? ?? false,
  cookies: json['cookies'] == null
      ? const <CookieProfile>[]
      : _cookieProfilesFromJson(json['cookies']),
  processing: json['processing'] == null
      ? const ProcessingSettings()
      : _processingFromJson(json['processing']),
  network: json['network'] == null
      ? const NetworkSettings()
      : _networkFromJson(json['network']),
  behavior: json['behavior'] == null
      ? const BehaviorSettings()
      : _behaviorFromJson(json['behavior']),
  format: json['format'] == null
      ? const FormatSettings()
      : _formatFromJson(json['format']),
  updating: json['updating'] == null
      ? const UpdatingSettings()
      : _updatingFromJson(json['updating']),
  poTokenEnabled: json['poTokenEnabled'] as bool? ?? false,
  poTokenPort: (json['poTokenPort'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'ytDlpPath': instance.ytDlpPath,
      'ffmpegPath': instance.ffmpegPath,
      'aria2cPath': instance.aria2cPath,
      'useAria2c': instance.useAria2c,
      'outputDirectory': instance.outputDirectory,
      'themeMode': instance.themeMode,
      'contrastLevel': instance.contrastLevel,
      'locale': instance.locale,
      'dynamicColor': instance.dynamicColor,
      'autoRetry': instance.autoRetry,
      'maxRetries': instance.maxRetries,
      'maxConcurrent': instance.maxConcurrent,
      'notifications': instance.notifications,
      'filenameTemplate': instance.filenameTemplate,
      'quickDownloadMode': instance.quickDownloadMode,
      'incognitoMode': instance.incognitoMode,
      'navOrder': instance.navOrder,
      'libraryLayout': instance.libraryLayout,
      'supportingPaneWidth': instance.supportingPaneWidth,
      'supportingPaneCollapsed': instance.supportingPaneCollapsed,
      'railMode': instance.railMode,
      'sideSheetFormatPicker': instance.sideSheetFormatPicker,
      'commandTemplates': _commandTemplatesToJson(instance.commandTemplates),
      'autoBackup': instance.autoBackup,
      'cookies': _cookieProfilesToJson(instance.cookies),
      'processing': _toJson(instance.processing),
      'network': _toJson(instance.network),
      'behavior': _toJson(instance.behavior),
      'format': _toJson(instance.format),
      'updating': _toJson(instance.updating),
      'poTokenEnabled': instance.poTokenEnabled,
      'poTokenPort': instance.poTokenPort,
    };

_CookieProfile _$CookieProfileFromJson(Map<String, dynamic> json) =>
    _CookieProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      fileName: json['fileName'] as String,
      createdAt: (json['createdAt'] as num).toInt(),
      userAgent: json['userAgent'] as String? ?? '',
    );

Map<String, dynamic> _$CookieProfileToJson(_CookieProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'fileName': instance.fileName,
      'createdAt': instance.createdAt,
      'userAgent': instance.userAgent,
    };
