// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Snarf';

  @override
  String get download => 'Download';

  @override
  String get library => 'Library';

  @override
  String get settings => 'Settings';

  @override
  String get queueActions => 'Queue actions';

  @override
  String get pauseAll => 'Pause all';

  @override
  String get resumeAll => 'Resume all';

  @override
  String get clearCompleted => 'Clear completed';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String unmatchedPath(String path) {
    return 'No page matches $path.';
  }

  @override
  String get backToDownloads => 'Back to downloads';

  @override
  String get downloadStarted => 'Download started.';

  @override
  String downloadsQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads queued',
      one: '1 download queued',
    );
    return '$_temp0';
  }

  @override
  String get downloadAVideo => 'Download a video';

  @override
  String get pasteDirectLinkAndroid =>
      'Paste a site URL or a direct .mp4, .webm or .m4a link.';

  @override
  String get pasteSiteLinkDesktop =>
      'Paste a link from YouTube or another supported site.';

  @override
  String get video => 'Video';

  @override
  String get playlist => 'Playlist';

  @override
  String get videoUrl => 'Video URL';

  @override
  String get playlistUrl => 'Playlist URL';

  @override
  String get urlHint => 'https://…';

  @override
  String get pasteFromClipboard => 'Paste from clipboard';

  @override
  String get inspect => 'Inspect';

  @override
  String get checking => 'Checking…';

  @override
  String get activity => 'Activity';

  @override
  String get noActiveDownloads => 'No active downloads';

  @override
  String get quality => 'Quality';

  @override
  String qualityValue(String label, String extension) {
    return '$label · $extension';
  }

  @override
  String get change => 'Change';

  @override
  String videosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get qualityForAllVideos => 'Quality for all videos';

  @override
  String selectVideos(int count) {
    return 'Select videos ($count)';
  }

  @override
  String get unknownChannel => 'Unknown channel';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get formatBest => 'Best';

  @override
  String get formatAudio => 'Audio';

  @override
  String get formatBestQuality => 'Best quality';

  @override
  String get formatAudioOnly => 'Audio only';

  @override
  String formatPlusAudio(String label, String audio) {
    return '$label + $audio';
  }

  @override
  String get resumeDownload => 'Resume download';

  @override
  String get pauseDownload => 'Pause download';

  @override
  String get retryDownload => 'Retry download';

  @override
  String get cancelDownload => 'Cancel download';

  @override
  String get moreActions => 'More actions';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get reorderDownload => 'Drag to reorder download';

  @override
  String secondsLeft(int seconds) {
    return '${seconds}s left';
  }

  @override
  String queuedRetry(int attempt, String error) {
    return 'Retry $attempt · $error';
  }

  @override
  String get queued => 'Queued';

  @override
  String pausedStatus(int percent) {
    return 'Paused · $percent%';
  }

  @override
  String get failed => 'Failed';

  @override
  String get canceled => 'Canceled';

  @override
  String get completed => 'Completed';

  @override
  String speedKB(int value) {
    return '$value KB/s';
  }

  @override
  String speedMB(String value) {
    return '$value MB/s';
  }

  @override
  String shortDuration(int minutes, String seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String bytesKB(int value) {
    return '$value KB';
  }

  @override
  String bytesMB(String value) {
    return '$value MB';
  }

  @override
  String fpsUnit(int count) {
    return '$count fps';
  }

  @override
  String bitrateUnit(int count) {
    return '$count kbps';
  }

  @override
  String get chooseQuality => 'Choose quality';

  @override
  String get recommended => 'Recommended';

  @override
  String get allFormats => 'All formats';

  @override
  String get mergeWithAudio => 'Merge with audio';

  @override
  String get cancel => 'Cancel';

  @override
  String get useFormat => 'Use format';

  @override
  String get downloadPlaylist => 'Download playlist';

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String addToQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count to queue',
      one: 'Add 1 to queue',
    );
    return '$_temp0';
  }

  @override
  String get sortDownloads => 'Sort downloads';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortDate => 'Date';

  @override
  String get sortName => 'Name';

  @override
  String get sortSize => 'Size';

  @override
  String get sortAscending => 'Ascending';

  @override
  String get sortDescending => 'Descending';

  @override
  String get newestFirst => 'Newest first';

  @override
  String get oldestFirst => 'Oldest first';

  @override
  String get name => 'Name';

  @override
  String get largestFirst => 'Largest first';

  @override
  String get searchDownloads => 'Search downloads';

  @override
  String get nothingDownloadedYet => 'Nothing downloaded yet';

  @override
  String get noMatchingDownloads => 'No matching downloads';

  @override
  String get finishedDownloadsAppearHere =>
      'Finished downloads will appear here.';

  @override
  String get tryDifferentSearch => 'Try a different search term.';

  @override
  String get selectDownloadForDetails =>
      'Select a download to see its details.';

  @override
  String get downloadNotFound => 'This download no longer exists.';

  @override
  String get deleteDownloadTitle => 'Delete download?';

  @override
  String deleteDownloadBody(String title) {
    return '“$title” will be removed from your device. This cannot be undone.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get downloadDeleted => 'Download deleted.';

  @override
  String get undo => 'Undo';

  @override
  String get renameDownload => 'Rename download';

  @override
  String get save => 'Save';

  @override
  String get couldNotRename => 'Could not rename the file on disk.';

  @override
  String get open => 'Open';

  @override
  String get share => 'Share';

  @override
  String get rename => 'Rename';

  @override
  String partOf(int index, String playlist) {
    return 'Part $index of $playlist';
  }

  @override
  String get engine => 'Engine';

  @override
  String get androidEngineNote =>
      'Android bundles yt-dlp, ffmpeg and aria2c as native libraries, so site URLs and audio merging work on this device too.';

  @override
  String get ytDlpPath => 'yt-dlp path';

  @override
  String get ffmpegPath => 'ffmpeg path';

  @override
  String get aria2cPath => 'aria2c path';

  @override
  String get useAria2c => 'Use aria2c downloader';

  @override
  String get useAria2cSubtitle =>
      'Multi-connection downloads for direct URLs; fragmented formats still use the native downloader.';

  @override
  String toolAvailable(String tool, String path) {
    return '$tool: $path';
  }

  @override
  String toolMissing(String tool) {
    return '$tool was not found.';
  }

  @override
  String get componentUpdates => 'Component updates';

  @override
  String get componentUpdatesSubtitle =>
      'Versions of every bundled download component.';

  @override
  String get manageUpdates => 'Manage updates';

  @override
  String get updateComponent => 'Check for updates';

  @override
  String get recheckComponent => 'Recheck version';

  @override
  String get bundledWithApp => 'Bundled in the app — update by reinstalling';

  @override
  String get bundledWithRelease =>
      'Bundled with the release — reinstall to replace';

  @override
  String componentVersion(String version) {
    return 'Version $version';
  }

  @override
  String get autoDetect => 'Auto-detect';

  @override
  String get check => 'Check';

  @override
  String get updateYtDlp => 'Update yt-dlp';

  @override
  String get ytDlpNotFound => 'yt-dlp was not found.';

  @override
  String get ytDlpNotFoundSettings =>
      'yt-dlp was not found. Set its path in Settings or run tool/setup_binaries.sh.';

  @override
  String get ytDlpUpToDate => 'yt-dlp is up to date.';

  @override
  String updateFailed(String error) {
    return 'Update failed: $error';
  }

  @override
  String get downloadsSettings => 'Downloads';

  @override
  String get outputFolder => 'Output folder';

  @override
  String get filenameTemplate => 'Filename template';

  @override
  String get filenameTemplateHint => '%(title)s.%(ext)s';

  @override
  String get queueSettings => 'Queue';

  @override
  String get concurrentDownloads => 'Concurrent downloads';

  @override
  String get retriesOff => 'Off';

  @override
  String get automaticRetries => 'Automatic retries';

  @override
  String get retryOnFailure => 'Retry on failure';

  @override
  String get completionNotifications => 'Completion notifications';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get dynamicColor => 'Dynamic color';

  @override
  String get dynamicColorSubtitle => 'Use colors from your wallpaper';

  @override
  String get language => 'Language';

  @override
  String get extraArgs => 'Extra args';

  @override
  String get extraArgsHint => 'e.g. --rate-limit 1M';

  @override
  String get extraArgsInvalid => 'Extra args must be empty or start with --';

  @override
  String get quickDownloadMode => 'Quick download mode';

  @override
  String get quickDownloadModeSubtitle =>
      'Start downloads immediately without inspecting';

  @override
  String get incognitoMode => 'Incognito mode';

  @override
  String get incognitoModeSubtitle => 'Don\'t save download history or logs';

  @override
  String get navOrder => 'Navigation order';

  @override
  String get navOrderSubtitle => 'Drag to reorder, toggle to hide destinations';

  @override
  String get libraryLayout => 'Library layout';

  @override
  String get libraryLayoutList => 'List';

  @override
  String get libraryLayoutGrid => 'Grid';

  @override
  String get libraryLayoutCompact => 'Compact';

  @override
  String get coreTab => 'Core';

  @override
  String get packagesTab => 'Packages';

  @override
  String get notAvailableOnAndroid => 'Not available on Android';

  @override
  String get notInstalled => 'Not installed';

  @override
  String get includePrerelease => 'Include pre-release packages';

  @override
  String get appCache => 'App cache';

  @override
  String get leftoverParts => 'Leftover .part files';

  @override
  String get noFilesToClean => 'No files to clean';

  @override
  String get clear => 'Clear';

  @override
  String get backupRestore => 'Backup & restore';

  @override
  String get createBackup => 'Create backup';

  @override
  String get restoreBackup => 'Restore backup';

  @override
  String get autoBackup => 'Automatic backups';

  @override
  String get autoBackupSubtitle => 'Create a backup once per week';

  @override
  String backupCreated(Object path) {
    return 'Backup created: $path';
  }

  @override
  String get restoreBackupBody =>
      'This will overwrite your current settings. Continue?';

  @override
  String get noBackups => 'No backups found';

  @override
  String get packageUpdateExternal =>
      'Packages must be updated with your system package manager.';

  @override
  String get restoreSuccess => 'Backup restored successfully';

  @override
  String restoreFailed(Object error) {
    return 'Failed to restore backup: $error';
  }

  @override
  String get filesManager => 'Files manager';

  @override
  String get clearAllCaches => 'Clear all caches';

  @override
  String cacheSize(Object size) {
    return '$size';
  }

  @override
  String get poTokenProvider => 'Use built-in PO token provider';

  @override
  String get poTokenProviderSubtitle =>
      'Host a local PO token server for YouTube';

  @override
  String poTokenActive(Object port) {
    return 'Server active on port $port';
  }

  @override
  String get poTokenRequiresDeno => 'Install Deno package to enable';

  @override
  String get filterAll => 'All';

  @override
  String get filterVideo => 'Video';

  @override
  String get filterAudio => 'Audio';

  @override
  String get commandTemplates => 'Command templates';

  @override
  String get commandTemplatesSubtitle =>
      'Save and reuse yt-dlp argument templates';

  @override
  String get recommendationsTitle => 'Quick start';

  @override
  String get recommendationQuickHint =>
      'Enable quick download mode in Settings for one-tap downloads';

  @override
  String get recommendationPlaylistHint =>
      'Switch to Playlist above to download multiple videos at once';

  @override
  String get noActiveDownloadsHint =>
      'Paste a URL above to start your first download';

  @override
  String get scheduleInPast => 'Scheduled time must be in the future.';

  @override
  String get noTemplates => 'No templates saved';

  @override
  String get editTemplate => 'Edit template';

  @override
  String get deleteTemplate => 'Delete template';

  @override
  String get newTemplate => 'New template';

  @override
  String get templateLabel => 'Template label';

  @override
  String get templateArgs => 'yt-dlp arguments';

  @override
  String get templateArgsHint => 'e.g. --sponsorblock-mark all --write-subs';

  @override
  String get scheduleDownload => 'Schedule download';

  @override
  String get scheduleDownloadSubtitle => 'Pick date and time';

  @override
  String scheduledFor(Object date, Object time) {
    return 'Scheduled for $date at $time';
  }

  @override
  String get scheduledStatus => 'Scheduled';

  @override
  String get duplicateDownloadTitle => 'Download already exists';

  @override
  String duplicateDownloadBody(Object location) {
    return 'This URL is already in your $location.';
  }

  @override
  String get duplicateDownloadQueue => 'queue';

  @override
  String get duplicateDownloadLibrary => 'library';

  @override
  String get resumeExisting => 'Resume existing';

  @override
  String get downloadAnyway => 'Download anyway';

  @override
  String get searchHistory => 'Search history';

  @override
  String get clearHistory => 'Clear history';

  @override
  String failedFetches(Object count) {
    return 'Failed to fetch ($count)';
  }

  @override
  String get retryAll => 'Retry all';

  @override
  String get downloadFetched => 'Download fetched';

  @override
  String get shareCardAudio => 'Audio';

  @override
  String get shareCardVideo => 'Video';

  @override
  String get quickDownload => 'Quick download';

  @override
  String get quickDownloadTooltip => 'Quick download with best quality';

  @override
  String get searchHistoryHint => 'Select a previously used URL';

  @override
  String get customize => 'Customize';

  @override
  String get clipboardQuickButton => 'Process clipboard link';

  @override
  String get swipeRetry => 'Swipe left to retry';

  @override
  String get swipeDelete => 'Swipe right to delete';

  @override
  String get enterVideoUrl => 'Enter a video URL.';

  @override
  String get urlHasLineBreaks => 'URL must not contain line breaks.';

  @override
  String get urlStartsWithDash => 'URLs cannot start with \"-\".';

  @override
  String get urlMustBeHttp => 'Use an http:// or https:// URL.';

  @override
  String get urlMissingHost => 'URL is missing a host.';

  @override
  String get invalidJsonResponse => 'yt-dlp did not return a JSON object.';

  @override
  String get untitledVideo => 'Untitled video';

  @override
  String get untitledItem => 'Untitled item';

  @override
  String get untitledPlaylist => 'Untitled playlist';

  @override
  String get interruptedDownload => 'Download was interrupted.';

  @override
  String retryStatus(int attempt, int max, String message) {
    return 'Retry $attempt/$max: $message';
  }

  @override
  String get downloadCompleteNotification => 'Download complete';

  @override
  String get downloadFailedNotification => 'Download failed';

  @override
  String get androidUnsupportedLink =>
      'This link needs yt-dlp, which cannot run on Android. Use a direct .mp4/.webm/.m4a URL, or download on desktop.';

  @override
  String dateLabel(int day, String month, int year) {
    return '$day $month $year';
  }

  @override
  String get monthJanuary => 'Jan';

  @override
  String get monthFebruary => 'Feb';

  @override
  String get monthMarch => 'Mar';

  @override
  String get monthApril => 'Apr';

  @override
  String get monthMay => 'May';

  @override
  String get monthJune => 'Jun';

  @override
  String get monthJuly => 'Jul';

  @override
  String get monthAugust => 'Aug';

  @override
  String get monthSeptember => 'Sep';

  @override
  String get monthOctober => 'Oct';

  @override
  String get monthNovember => 'Nov';

  @override
  String get monthDecember => 'Dec';

  @override
  String savedTo(String fileName) {
    return 'Saved to $fileName';
  }

  @override
  String get typeAudio => 'Audio';

  @override
  String get typeVideo => 'Video';

  @override
  String get typeCommand => 'Command';

  @override
  String get downloadTitleField => 'Title';

  @override
  String get downloadAuthorField => 'Author';

  @override
  String get downloadContainer => 'Container';

  @override
  String get templatesSection => 'Command templates';

  @override
  String get embedMetadataOption => 'Embed metadata';

  @override
  String get embedSubsOption => 'Embed subtitles';

  @override
  String get writeSubsOption => 'Save subtitles';

  @override
  String get addChaptersOption => 'Add chapters';

  @override
  String get embedThumbnailOption => 'Embed thumbnail';

  @override
  String get sponsorBlockOption => 'SponsorBlock';

  @override
  String get networkOptions => 'Network options';

  @override
  String get cookieProfile => 'Cookies file path';

  @override
  String get proxyUrl => 'Proxy URL';

  @override
  String get limitRate => 'Limit rate (e.g. 1M)';

  @override
  String get saveForLater => 'Save for later';

  @override
  String get selectAllResults => 'Select all';

  @override
  String get invertSelection => 'Invert selection';

  @override
  String get clearResults => 'Clear results';

  @override
  String resultsCount(int count) {
    return '$count results';
  }

  @override
  String downloadSelected(int count) {
    return 'Download $count';
  }

  @override
  String failedSearches(String items) {
    return 'Failed to fetch: $items';
  }

  @override
  String get allOptions => 'All options';

  @override
  String get alsoAudioSetting => 'Also download as audio';

  @override
  String get archivePath => 'Download archive file';

  @override
  String get audioBitrateSetting => 'Audio bitrate (kbps)';

  @override
  String get audioFormatSetting => 'Audio format';

  @override
  String get autoUpdate => 'Auto-update yt-dlp on startup';

  @override
  String get bufferSize => 'Buffer size';

  @override
  String get channelMaster => 'Master';

  @override
  String get channelNightly => 'Nightly';

  @override
  String get channelStable => 'Stable';

  @override
  String get checkClipboardSetting => 'Check clipboard for links';

  @override
  String get checkNow => 'Check now';

  @override
  String get cleanupCadence => 'Clean up leftover downloads';

  @override
  String get concurrentFragmentsSetting => 'Concurrent fragments';

  @override
  String get cookieName => 'Name';

  @override
  String get cookieSaved => 'Cookies saved';

  @override
  String get cookiesSubtitle =>
      'Import cookies for private or age-restricted content';

  @override
  String get cookiesTextHint => 'Paste Netscape cookies.txt content';

  @override
  String get cookiesTitle => 'Cookies';

  @override
  String get customHeaders => 'Custom headers (Name: value, one per line)';

  @override
  String get delayMax => 'Maximum delay between downloads (seconds)';

  @override
  String get delayMin => 'Minimum delay between downloads (seconds)';

  @override
  String get deleteCookie => 'Delete';

  @override
  String get downloadCardSections => 'Download card sections';

  @override
  String get downloadCardSectionsHint =>
      'Choose which sections appear in the download card';

  @override
  String get downloadSettings => 'Downloads';

  @override
  String get duplicateArchive => 'Download archive';

  @override
  String get duplicateFullConfig => 'Full configuration';

  @override
  String get duplicateModeSetting => 'Prevent duplicate downloads';

  @override
  String get duplicateOff => 'Off';

  @override
  String get duplicateUrlType => 'URL and type';

  @override
  String get exportCookies => 'Copy cookies';

  @override
  String get forceIpv4Setting => 'Force IPv4';

  @override
  String get formatFilter => 'Format filter';

  @override
  String get formatFilterSmallest => 'Smallest per resolution';

  @override
  String get formatFilterSuggested => 'Suggested';

  @override
  String get formatOrder => 'Format order';

  @override
  String get formatSettings => 'Format';

  @override
  String get geoBypassSetting => 'Geo bypass';

  @override
  String get hideThumbnails => 'Hide thumbnails';

  @override
  String get importCookiesClipboard => 'Import cookies from clipboard';

  @override
  String get logDownloadsSetting => 'Log every download';

  @override
  String get logsCleared => 'Logs cleared';

  @override
  String get logsTitle => 'Download logs';

  @override
  String get logWrap => 'Wrap text';

  @override
  String get matchFiltersSetting => 'Match filter (yt-dlp)';

  @override
  String get maxDownloadsSetting => 'Maximum downloads';

  @override
  String get maxSleepIntervalSetting => 'Maximum sleep interval (seconds)';

  @override
  String get meteredGuard => 'Wait for Wi-Fi on metered networks';

  @override
  String get mtimeSetting => 'Use Last-Modified as file time';

  @override
  String get networkSettings => 'Network';

  @override
  String get newCookie => 'New cookie';

  @override
  String get newSource => 'New source';

  @override
  String get noCookies => 'No cookies imported';

  @override
  String get noLogs => 'No logs yet';

  @override
  String get noSources => 'No observed sources';

  @override
  String get pauseSource => 'Pause';

  @override
  String get playlistItemsSetting => 'Playlist items (e.g. 1-5)';

  @override
  String get preferredSearchEngine => 'Preferred search engine';

  @override
  String get preferredType => 'Preferred download type';

  @override
  String get processingSettings => 'Processing';

  @override
  String get rememberType => 'Remember last download type';

  @override
  String get remuxOnlySetting => 'Remux instead of recode';

  @override
  String get rescanSource => 'Rescan';

  @override
  String get resetSection => 'Reset';

  @override
  String get resumeSource => 'Resume';

  @override
  String get scheduleWindowSetting => 'Only download during a time window';

  @override
  String get searchCount => 'Results per search';

  @override
  String get setPermissions => 'set permissions';

  @override
  String get showDownloadCardSetting => 'Show download card';

  @override
  String get skipBacklog => 'Skip current backlog';

  @override
  String get sleepIntervalSetting => 'Sleep interval (seconds)';

  @override
  String get socketTimeoutSetting => 'Socket timeout (seconds)';

  @override
  String get sourceConfig => 'Source configuration';

  @override
  String get sourceEveryDays => 'Every N days';

  @override
  String get sourceEveryHours => 'Every N hours';

  @override
  String get sourceEveryWeeks => 'Every N weeks';

  @override
  String get sourceGetNewOnly => 'Get new uploads only';

  @override
  String sourceNextRun(String value) {
    return 'Next: $value';
  }

  @override
  String get sourcePaused => 'Paused';

  @override
  String sourceProcessed(int count) {
    return '$count processed';
  }

  @override
  String get sourceRetryMissing => 'Retry missing downloads';

  @override
  String sourceRuns(int count) {
    return '$count runs';
  }

  @override
  String get sourcesTitle => 'Observe sources';

  @override
  String get sourceSync => 'Sync with source';

  @override
  String get sourceUrl => 'Source URL';

  @override
  String get sponsorBlockApi => 'SponsorBlock API URL';

  @override
  String get sponsorBlockCategories => 'SponsorBlock categories';

  @override
  String get subLanguages => 'Subtitle languages';

  @override
  String get subtitleFormat => 'Subtitle format';

  @override
  String get thumbnailFormatSetting => 'Thumbnail format';

  @override
  String updateAvailable(String version) {
    return 'New: $version';
  }

  @override
  String get updateChannel => 'yt-dlp update channel';

  @override
  String get updateFormatsOnOpen => 'Update formats when opening the card';

  @override
  String get updateWhileDownloading => 'Update yt-dlp while downloading';

  @override
  String get updatingSettings => 'Updating';

  @override
  String get useCookiesSetting => 'Use cookies';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get videoFormatSetting => 'Video format';

  @override
  String get windowEnd => 'Window end (HH:mm)';

  @override
  String get windowStart => 'Window start (HH:mm)';

  @override
  String get writeAutoSubsSetting => 'Save automatic subtitles';

  @override
  String get writeDescriptionSetting => 'Save description';

  @override
  String get writeThumbnailSetting => 'Save thumbnail';

  @override
  String get savedDownloads => 'Saved downloads';

  @override
  String get selectBetween => 'Select between';

  @override
  String get reverseList => 'Reverse';

  @override
  String get exportTemplates => 'Export templates';

  @override
  String get importTemplates => 'Import templates';

  @override
  String get templatesExported => 'Templates copied to clipboard';

  @override
  String get templatesImported => 'Templates imported';

  @override
  String get templatesImportInvalid =>
      'Clipboard does not contain valid templates';

  @override
  String get writeInfoJsonSetting => 'Write info JSON';

  @override
  String get splitChaptersSetting => 'Split by chapters';

  @override
  String get cookiesFromBrowser => 'Cookies from browser (e.g. firefox)';

  @override
  String get usernameSetting => 'Username';

  @override
  String get passwordSetting => 'Password';

  @override
  String get videoPasswordSetting => 'Video password';

  @override
  String get extractorArgsSetting =>
      'Extractor arguments (e.g. youtube:player_client=web)';

  @override
  String get youtubePlayerClient => 'YouTube player client';

  @override
  String get abortOnErrorSetting => 'Abort on error';

  @override
  String get overwritesSetting => 'Overwrite existing files';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalUrl => 'URL (optional)';

  @override
  String get terminalArgsHint => 'yt-dlp arguments';

  @override
  String get terminalRun => 'Run command';

  @override
  String get terminalOutput => 'Output';

  @override
  String get terminalInsertTemplate => 'Insert template';

  @override
  String get terminalEmpty => 'No output yet';

  @override
  String get downloadSections => 'Sections (e.g. *10:15-inf, one per line)';

  @override
  String get forceKeyframesSetting => 'Force keyframes at cuts';

  @override
  String get cropSetting => 'Crop (width:height:x:y)';

  @override
  String get liveFromStartSetting => 'Live from start';

  @override
  String get waitForVideoSetting => 'Wait for scheduled stream';

  @override
  String get waitForVideoMin => 'Min wait (minutes)';

  @override
  String get waitForVideoMax => 'Max wait (minutes)';

  @override
  String get customChannels => 'Custom update channels';

  @override
  String get customChannelHint =>
      'Use a fork or mirror repository (owner/repo)';

  @override
  String get addChannel => 'Add channel';

  @override
  String get channelName => 'Channel name';

  @override
  String get channelRepo => 'GitHub repository';

  @override
  String get deleteChannel => 'Delete channel';

  @override
  String get exportBackupClipboard => 'Copy backup';

  @override
  String get importBackupClipboard => 'Paste backup';

  @override
  String get backupCopied => 'Backup copied to clipboard';

  @override
  String get backupImportInvalid => 'Clipboard does not contain a valid backup';

  @override
  String get paneResizeHandle => 'Resize supporting pane';

  @override
  String paneWidth(int width) {
    return 'Pane width: $width pixels';
  }

  @override
  String get collapsePane => 'Collapse supporting pane';

  @override
  String get expandPane => 'Expand supporting pane';

  @override
  String get railModeSetting => 'Navigation rail';

  @override
  String get railModeAuto => 'Automatic';

  @override
  String get railModeCollapsed => 'Always collapsed';

  @override
  String get railModeExpanded => 'Always expanded';

  @override
  String get sideSheetPickerSetting =>
      'Side-sheet format picker on wide windows';

  @override
  String get toggleNavigationRail => 'Show or hide navigation labels';

  @override
  String get resetPaneWidth => 'Reset pane width';

  @override
  String get searching => 'Searching…';

  @override
  String get sourceInterval => 'Repeat every (N)';

  @override
  String get sourceWeekdays => 'Days of week';

  @override
  String get sourceDayOfMonth => 'Day of month (0 = any)';

  @override
  String get sourceMaxRuns => 'Maximum runs (0 = unlimited)';

  @override
  String get deleteSource => 'Delete source';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get cardSectionAudio => 'Audio options';

  @override
  String get cardSectionVideo => 'Video options';

  @override
  String get cookiesEmpty => 'Paste cookie content first';

  @override
  String get updateCheckFailed => 'Could not check for updates';

  @override
  String filesClearFailed(int count) {
    return 'Could not delete $count file(s)';
  }

  @override
  String get shareInspectFailed => 'Could not load details for this link';

  @override
  String get copy => 'Copy';

  @override
  String get increaseFontSize => 'Increase text size';

  @override
  String get decreaseFontSize => 'Decrease text size';

  @override
  String get clearSchedule => 'Clear schedule';

  @override
  String get clearLogs => 'Clear logs';

  @override
  String get clearLogsBody =>
      'All download logs will be deleted. This cannot be undone.';

  @override
  String get noFormats => 'No formats available';

  @override
  String get noPlaylistEntries => 'No playable entries in this playlist';

  @override
  String get loadFailed => 'Could not load';

  @override
  String get confirmDelete => 'Delete this item?';

  @override
  String get recentCompletions => 'Recently completed';

  @override
  String get contrastLevel => 'Contrast';

  @override
  String get contrastStandard => 'Standard';

  @override
  String get contrastMedium => 'Medium';

  @override
  String get contrastHigh => 'High';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filtersLabel => 'Filter';
}
