import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application name shown in the title bar, notifications and Android launcher.
  ///
  /// In en, this message translates to:
  /// **'Snarf'**
  String get appTitle;

  /// Navigation destination, page title and the primary action button label.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @queueActions.
  ///
  /// In en, this message translates to:
  /// **'Queue actions'**
  String get queueActions;

  /// No description provided for @pauseAll.
  ///
  /// In en, this message translates to:
  /// **'Pause all'**
  String get pauseAll;

  /// No description provided for @resumeAll.
  ///
  /// In en, this message translates to:
  /// **'Resume all'**
  String get resumeAll;

  /// No description provided for @clearCompleted.
  ///
  /// In en, this message translates to:
  /// **'Clear completed'**
  String get clearCompleted;

  /// Title of the go_router error screen.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// Body of the error screen showing the unmatched URL path.
  ///
  /// In en, this message translates to:
  /// **'No page matches {path}.'**
  String unmatchedPath(String path);

  /// No description provided for @backToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Back to downloads'**
  String get backToDownloads;

  /// No description provided for @downloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started.'**
  String get downloadStarted;

  /// Snackbar shown after queueing a playlist selection.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download queued} other{{count} downloads queued}}'**
  String downloadsQueued(int count);

  /// No description provided for @downloadAVideo.
  ///
  /// In en, this message translates to:
  /// **'Download a video'**
  String get downloadAVideo;

  /// No description provided for @pasteDirectLinkAndroid.
  ///
  /// In en, this message translates to:
  /// **'Paste a site URL or a direct .mp4, .webm or .m4a link.'**
  String get pasteDirectLinkAndroid;

  /// No description provided for @pasteSiteLinkDesktop.
  ///
  /// In en, this message translates to:
  /// **'Paste a link from YouTube or another supported site.'**
  String get pasteSiteLinkDesktop;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @playlist.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get playlist;

  /// No description provided for @videoUrl.
  ///
  /// In en, this message translates to:
  /// **'Video URL'**
  String get videoUrl;

  /// No description provided for @playlistUrl.
  ///
  /// In en, this message translates to:
  /// **'Playlist URL'**
  String get playlistUrl;

  /// Input hint for the URL field; keep the URL scheme unchanged.
  ///
  /// In en, this message translates to:
  /// **'https://…'**
  String get urlHint;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get pasteFromClipboard;

  /// No description provided for @inspect.
  ///
  /// In en, this message translates to:
  /// **'Inspect'**
  String get inspect;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checking;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @noActiveDownloads.
  ///
  /// In en, this message translates to:
  /// **'No active downloads'**
  String get noActiveDownloads;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// Selected quality shown under the Quality label, e.g. '1080p · mp4'.
  ///
  /// In en, this message translates to:
  /// **'{label} · {extension}'**
  String qualityValue(String label, String extension);

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Playlist entry count shown on the playlist card.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}}'**
  String videosCount(int count);

  /// No description provided for @qualityForAllVideos.
  ///
  /// In en, this message translates to:
  /// **'Quality for all videos'**
  String get qualityForAllVideos;

  /// Button that opens the playlist entry picker.
  ///
  /// In en, this message translates to:
  /// **'Select videos ({count})'**
  String selectVideos(int count);

  /// No description provided for @unknownChannel.
  ///
  /// In en, this message translates to:
  /// **'Unknown channel'**
  String get unknownChannel;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @formatBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get formatBest;

  /// No description provided for @formatAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get formatAudio;

  /// No description provided for @formatBestQuality.
  ///
  /// In en, this message translates to:
  /// **'Best quality'**
  String get formatBestQuality;

  /// No description provided for @formatAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio only'**
  String get formatAudioOnly;

  /// Label of a merged video-only format plus an audio track.
  ///
  /// In en, this message translates to:
  /// **'{label} + {audio}'**
  String formatPlusAudio(String label, String audio);

  /// No description provided for @resumeDownload.
  ///
  /// In en, this message translates to:
  /// **'Resume download'**
  String get resumeDownload;

  /// No description provided for @pauseDownload.
  ///
  /// In en, this message translates to:
  /// **'Pause download'**
  String get pauseDownload;

  /// No description provided for @retryDownload.
  ///
  /// In en, this message translates to:
  /// **'Retry download'**
  String get retryDownload;

  /// No description provided for @cancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel download'**
  String get cancelDownload;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @reorderDownload.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder download'**
  String get reorderDownload;

  /// Download ETA in seconds, shown in the activity card and foreground notification.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s left'**
  String secondsLeft(int seconds);

  /// Status line for a queued download waiting to be retried.
  ///
  /// In en, this message translates to:
  /// **'Retry {attempt} · {error}'**
  String queuedRetry(int attempt, String error);

  /// No description provided for @queued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get queued;

  /// Status line for a paused download.
  ///
  /// In en, this message translates to:
  /// **'Paused · {percent}%'**
  String pausedStatus(int percent);

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Download speed in kilobytes per second.
  ///
  /// In en, this message translates to:
  /// **'{value} KB/s'**
  String speedKB(int value);

  /// Download speed in megabytes per second.
  ///
  /// In en, this message translates to:
  /// **'{value} MB/s'**
  String speedMB(String value);

  /// Compact duration such as '3m 05s'. The seconds placeholder already includes zero padding.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String shortDuration(int minutes, String seconds);

  /// File size in kilobytes.
  ///
  /// In en, this message translates to:
  /// **'{value} KB'**
  String bytesKB(int value);

  /// File size in megabytes.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String bytesMB(String value);

  /// Frame rate shown in the format details row.
  ///
  /// In en, this message translates to:
  /// **'{count} fps'**
  String fpsUnit(int count);

  /// Bitrate shown in the format details row.
  ///
  /// In en, this message translates to:
  /// **'{count} kbps'**
  String bitrateUnit(int count);

  /// No description provided for @chooseQuality.
  ///
  /// In en, this message translates to:
  /// **'Choose quality'**
  String get chooseQuality;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @allFormats.
  ///
  /// In en, this message translates to:
  /// **'All formats'**
  String get allFormats;

  /// No description provided for @mergeWithAudio.
  ///
  /// In en, this message translates to:
  /// **'Merge with audio'**
  String get mergeWithAudio;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @useFormat.
  ///
  /// In en, this message translates to:
  /// **'Use format'**
  String get useFormat;

  /// No description provided for @downloadPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Download playlist'**
  String get downloadPlaylist;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get deselectAll;

  /// Confirm button in the playlist picker.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 to queue} other{Add {count} to queue}}'**
  String addToQueue(int count);

  /// No description provided for @sortDownloads.
  ///
  /// In en, this message translates to:
  /// **'Sort downloads'**
  String get sortDownloads;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sortDate;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sortSize;

  /// No description provided for @sortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortAscending;

  /// No description provided for @sortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sortDescending;

  /// No description provided for @newestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get newestFirst;

  /// No description provided for @oldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get oldestFirst;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @largestFirst.
  ///
  /// In en, this message translates to:
  /// **'Largest first'**
  String get largestFirst;

  /// No description provided for @searchDownloads.
  ///
  /// In en, this message translates to:
  /// **'Search downloads'**
  String get searchDownloads;

  /// No description provided for @nothingDownloadedYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing downloaded yet'**
  String get nothingDownloadedYet;

  /// No description provided for @noMatchingDownloads.
  ///
  /// In en, this message translates to:
  /// **'No matching downloads'**
  String get noMatchingDownloads;

  /// No description provided for @finishedDownloadsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Finished downloads will appear here.'**
  String get finishedDownloadsAppearHere;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get tryDifferentSearch;

  /// No description provided for @selectDownloadForDetails.
  ///
  /// In en, this message translates to:
  /// **'Select a download to see its details.'**
  String get selectDownloadForDetails;

  /// No description provided for @downloadNotFound.
  ///
  /// In en, this message translates to:
  /// **'This download no longer exists.'**
  String get downloadNotFound;

  /// No description provided for @deleteDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete download?'**
  String get deleteDownloadTitle;

  /// Confirmation body for deleting a completed download.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed from your device. This cannot be undone.'**
  String deleteDownloadBody(String title);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @downloadDeleted.
  ///
  /// In en, this message translates to:
  /// **'Download deleted.'**
  String get downloadDeleted;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @renameDownload.
  ///
  /// In en, this message translates to:
  /// **'Rename download'**
  String get renameDownload;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @couldNotRename.
  ///
  /// In en, this message translates to:
  /// **'Could not rename the file on disk.'**
  String get couldNotRename;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// Playlist position shown in a completed download's details.
  ///
  /// In en, this message translates to:
  /// **'Part {index} of {playlist}'**
  String partOf(int index, String playlist);

  /// No description provided for @engine.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get engine;

  /// No description provided for @androidEngineNote.
  ///
  /// In en, this message translates to:
  /// **'Android bundles yt-dlp, ffmpeg and aria2c as native libraries, so site URLs and audio merging work on this device too.'**
  String get androidEngineNote;

  /// No description provided for @ytDlpPath.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp path'**
  String get ytDlpPath;

  /// No description provided for @ffmpegPath.
  ///
  /// In en, this message translates to:
  /// **'ffmpeg path'**
  String get ffmpegPath;

  /// No description provided for @aria2cPath.
  ///
  /// In en, this message translates to:
  /// **'aria2c path'**
  String get aria2cPath;

  /// Opt-in toggle for yt-dlp's external downloader.
  ///
  /// In en, this message translates to:
  /// **'Use aria2c downloader'**
  String get useAria2c;

  /// No description provided for @useAria2cSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Multi-connection downloads for direct URLs; fragmented formats still use the native downloader.'**
  String get useAria2cSubtitle;

  /// Result of checking a bundled engine tool, e.g. 'ffmpeg: /path/to/ffmpeg'.
  ///
  /// In en, this message translates to:
  /// **'{tool}: {path}'**
  String toolAvailable(String tool, String path);

  /// Result of checking a missing engine tool.
  ///
  /// In en, this message translates to:
  /// **'{tool} was not found.'**
  String toolMissing(String tool);

  /// No description provided for @componentUpdates.
  ///
  /// In en, this message translates to:
  /// **'Component updates'**
  String get componentUpdates;

  /// No description provided for @componentUpdatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Versions of every bundled download component.'**
  String get componentUpdatesSubtitle;

  /// No description provided for @manageUpdates.
  ///
  /// In en, this message translates to:
  /// **'Manage updates'**
  String get manageUpdates;

  /// No description provided for @updateComponent.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateComponent;

  /// No description provided for @recheckComponent.
  ///
  /// In en, this message translates to:
  /// **'Recheck version'**
  String get recheckComponent;

  /// No description provided for @bundledWithApp.
  ///
  /// In en, this message translates to:
  /// **'Bundled in the app — update by reinstalling'**
  String get bundledWithApp;

  /// No description provided for @bundledWithRelease.
  ///
  /// In en, this message translates to:
  /// **'Bundled with the release — reinstall to replace'**
  String get bundledWithRelease;

  /// Version line in the component update manager.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String componentVersion(String version);

  /// No description provided for @autoDetect.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect'**
  String get autoDetect;

  /// No description provided for @check.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// No description provided for @updateYtDlp.
  ///
  /// In en, this message translates to:
  /// **'Update yt-dlp'**
  String get updateYtDlp;

  /// No description provided for @ytDlpNotFound.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp was not found.'**
  String get ytDlpNotFound;

  /// No description provided for @ytDlpNotFoundSettings.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp was not found. Set its path in Settings or run tool/setup_binaries.sh.'**
  String get ytDlpNotFoundSettings;

  /// No description provided for @ytDlpUpToDate.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp is up to date.'**
  String get ytDlpUpToDate;

  /// Snackbar shown when yt-dlp self-update fails.
  ///
  /// In en, this message translates to:
  /// **'Update failed: {error}'**
  String updateFailed(String error);

  /// No description provided for @downloadsSettings.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadsSettings;

  /// No description provided for @outputFolder.
  ///
  /// In en, this message translates to:
  /// **'Output folder'**
  String get outputFolder;

  /// No description provided for @filenameTemplate.
  ///
  /// In en, this message translates to:
  /// **'Filename template'**
  String get filenameTemplate;

  /// No description provided for @filenameTemplateHint.
  ///
  /// In en, this message translates to:
  /// **'%(title)s.%(ext)s'**
  String get filenameTemplateHint;

  /// No description provided for @queueSettings.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get queueSettings;

  /// No description provided for @concurrentDownloads.
  ///
  /// In en, this message translates to:
  /// **'Concurrent downloads'**
  String get concurrentDownloads;

  /// No description provided for @retriesOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get retriesOff;

  /// No description provided for @automaticRetries.
  ///
  /// In en, this message translates to:
  /// **'Automatic retries'**
  String get automaticRetries;

  /// No description provided for @retryOnFailure.
  ///
  /// In en, this message translates to:
  /// **'Retry on failure'**
  String get retryOnFailure;

  /// No description provided for @completionNotifications.
  ///
  /// In en, this message translates to:
  /// **'Completion notifications'**
  String get completionNotifications;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @dynamicColor.
  ///
  /// In en, this message translates to:
  /// **'Dynamic color'**
  String get dynamicColor;

  /// No description provided for @dynamicColorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use colors from your wallpaper'**
  String get dynamicColorSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @extraArgs.
  ///
  /// In en, this message translates to:
  /// **'Extra args'**
  String get extraArgs;

  /// No description provided for @extraArgsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. --rate-limit 1M'**
  String get extraArgsHint;

  /// No description provided for @extraArgsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Extra args must be empty or start with --'**
  String get extraArgsInvalid;

  /// No description provided for @quickDownloadMode.
  ///
  /// In en, this message translates to:
  /// **'Quick download mode'**
  String get quickDownloadMode;

  /// No description provided for @quickDownloadModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start downloads immediately without inspecting'**
  String get quickDownloadModeSubtitle;

  /// No description provided for @incognitoMode.
  ///
  /// In en, this message translates to:
  /// **'Incognito mode'**
  String get incognitoMode;

  /// No description provided for @incognitoModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t save download history or logs'**
  String get incognitoModeSubtitle;

  /// No description provided for @navOrder.
  ///
  /// In en, this message translates to:
  /// **'Navigation order'**
  String get navOrder;

  /// No description provided for @navOrderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder, toggle to hide destinations'**
  String get navOrderSubtitle;

  /// No description provided for @libraryLayout.
  ///
  /// In en, this message translates to:
  /// **'Library layout'**
  String get libraryLayout;

  /// No description provided for @libraryLayoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get libraryLayoutList;

  /// No description provided for @libraryLayoutGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get libraryLayoutGrid;

  /// No description provided for @libraryLayoutCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get libraryLayoutCompact;

  /// No description provided for @coreTab.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get coreTab;

  /// No description provided for @packagesTab.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get packagesTab;

  /// No description provided for @notAvailableOnAndroid.
  ///
  /// In en, this message translates to:
  /// **'Not available on Android'**
  String get notAvailableOnAndroid;

  /// No description provided for @notInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get notInstalled;

  /// No description provided for @includePrerelease.
  ///
  /// In en, this message translates to:
  /// **'Include pre-release packages'**
  String get includePrerelease;

  /// No description provided for @appCache.
  ///
  /// In en, this message translates to:
  /// **'App cache'**
  String get appCache;

  /// No description provided for @leftoverParts.
  ///
  /// In en, this message translates to:
  /// **'Leftover .part files'**
  String get leftoverParts;

  /// No description provided for @noFilesToClean.
  ///
  /// In en, this message translates to:
  /// **'No files to clean'**
  String get noFilesToClean;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & restore'**
  String get backupRestore;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get restoreBackup;

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups'**
  String get autoBackup;

  /// No description provided for @autoBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a backup once per week'**
  String get autoBackupSubtitle;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created: {path}'**
  String backupCreated(Object path);

  /// No description provided for @restoreBackupBody.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite your current settings. Continue?'**
  String get restoreBackupBody;

  /// No description provided for @noBackups.
  ///
  /// In en, this message translates to:
  /// **'No backups found'**
  String get noBackups;

  /// No description provided for @packageUpdateExternal.
  ///
  /// In en, this message translates to:
  /// **'Packages must be updated with your system package manager.'**
  String get packageUpdateExternal;

  /// No description provided for @restoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup restored successfully'**
  String get restoreSuccess;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore backup: {error}'**
  String restoreFailed(Object error);

  /// No description provided for @filesManager.
  ///
  /// In en, this message translates to:
  /// **'Files manager'**
  String get filesManager;

  /// No description provided for @clearAllCaches.
  ///
  /// In en, this message translates to:
  /// **'Clear all caches'**
  String get clearAllCaches;

  /// No description provided for @cacheSize.
  ///
  /// In en, this message translates to:
  /// **'{size}'**
  String cacheSize(Object size);

  /// No description provided for @poTokenProvider.
  ///
  /// In en, this message translates to:
  /// **'Use built-in PO token provider'**
  String get poTokenProvider;

  /// No description provided for @poTokenProviderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Host a local PO token server for YouTube'**
  String get poTokenProviderSubtitle;

  /// No description provided for @poTokenActive.
  ///
  /// In en, this message translates to:
  /// **'Server active on port {port}'**
  String poTokenActive(Object port);

  /// No description provided for @poTokenRequiresDeno.
  ///
  /// In en, this message translates to:
  /// **'Install Deno package to enable'**
  String get poTokenRequiresDeno;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get filterVideo;

  /// No description provided for @filterAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get filterAudio;

  /// No description provided for @commandTemplates.
  ///
  /// In en, this message translates to:
  /// **'Command templates'**
  String get commandTemplates;

  /// No description provided for @commandTemplatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save and reuse yt-dlp argument templates'**
  String get commandTemplatesSubtitle;

  /// No description provided for @recommendationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick start'**
  String get recommendationsTitle;

  /// No description provided for @recommendationQuickHint.
  ///
  /// In en, this message translates to:
  /// **'Enable quick download mode in Settings for one-tap downloads'**
  String get recommendationQuickHint;

  /// No description provided for @recommendationPlaylistHint.
  ///
  /// In en, this message translates to:
  /// **'Switch to Playlist above to download multiple videos at once'**
  String get recommendationPlaylistHint;

  /// No description provided for @noActiveDownloadsHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a URL above to start your first download'**
  String get noActiveDownloadsHint;

  /// No description provided for @scheduleInPast.
  ///
  /// In en, this message translates to:
  /// **'Scheduled time must be in the future.'**
  String get scheduleInPast;

  /// No description provided for @noTemplates.
  ///
  /// In en, this message translates to:
  /// **'No templates saved'**
  String get noTemplates;

  /// No description provided for @editTemplate.
  ///
  /// In en, this message translates to:
  /// **'Edit template'**
  String get editTemplate;

  /// No description provided for @deleteTemplate.
  ///
  /// In en, this message translates to:
  /// **'Delete template'**
  String get deleteTemplate;

  /// No description provided for @newTemplate.
  ///
  /// In en, this message translates to:
  /// **'New template'**
  String get newTemplate;

  /// No description provided for @templateLabel.
  ///
  /// In en, this message translates to:
  /// **'Template label'**
  String get templateLabel;

  /// No description provided for @templateArgs.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp arguments'**
  String get templateArgs;

  /// No description provided for @templateArgsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. --sponsorblock-mark all --write-subs'**
  String get templateArgsHint;

  /// No description provided for @scheduleDownload.
  ///
  /// In en, this message translates to:
  /// **'Schedule download'**
  String get scheduleDownload;

  /// No description provided for @scheduleDownloadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick date and time'**
  String get scheduleDownloadSubtitle;

  /// No description provided for @scheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for {date} at {time}'**
  String scheduledFor(Object date, Object time);

  /// No description provided for @scheduledStatus.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledStatus;

  /// No description provided for @duplicateDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download already exists'**
  String get duplicateDownloadTitle;

  /// No description provided for @duplicateDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'This URL is already in your {location}.'**
  String duplicateDownloadBody(Object location);

  /// No description provided for @duplicateDownloadQueue.
  ///
  /// In en, this message translates to:
  /// **'queue'**
  String get duplicateDownloadQueue;

  /// No description provided for @duplicateDownloadLibrary.
  ///
  /// In en, this message translates to:
  /// **'library'**
  String get duplicateDownloadLibrary;

  /// No description provided for @resumeExisting.
  ///
  /// In en, this message translates to:
  /// **'Resume existing'**
  String get resumeExisting;

  /// No description provided for @downloadAnyway.
  ///
  /// In en, this message translates to:
  /// **'Download anyway'**
  String get downloadAnyway;

  /// No description provided for @searchHistory.
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get searchHistory;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistory;

  /// No description provided for @failedFetches.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch ({count})'**
  String failedFetches(Object count);

  /// No description provided for @retryAll.
  ///
  /// In en, this message translates to:
  /// **'Retry all'**
  String get retryAll;

  /// No description provided for @downloadFetched.
  ///
  /// In en, this message translates to:
  /// **'Download fetched'**
  String get downloadFetched;

  /// No description provided for @shareCardAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get shareCardAudio;

  /// No description provided for @shareCardVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get shareCardVideo;

  /// No description provided for @quickDownload.
  ///
  /// In en, this message translates to:
  /// **'Quick download'**
  String get quickDownload;

  /// No description provided for @quickDownloadTooltip.
  ///
  /// In en, this message translates to:
  /// **'Quick download with best quality'**
  String get quickDownloadTooltip;

  /// No description provided for @searchHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Select a previously used URL'**
  String get searchHistoryHint;

  /// No description provided for @customize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get customize;

  /// No description provided for @clipboardQuickButton.
  ///
  /// In en, this message translates to:
  /// **'Process clipboard link'**
  String get clipboardQuickButton;

  /// No description provided for @swipeRetry.
  ///
  /// In en, this message translates to:
  /// **'Swipe left to retry'**
  String get swipeRetry;

  /// No description provided for @swipeDelete.
  ///
  /// In en, this message translates to:
  /// **'Swipe right to delete'**
  String get swipeDelete;

  /// No description provided for @enterVideoUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a video URL.'**
  String get enterVideoUrl;

  /// No description provided for @urlHasLineBreaks.
  ///
  /// In en, this message translates to:
  /// **'URL must not contain line breaks.'**
  String get urlHasLineBreaks;

  /// No description provided for @urlStartsWithDash.
  ///
  /// In en, this message translates to:
  /// **'URLs cannot start with \"-\".'**
  String get urlStartsWithDash;

  /// No description provided for @urlMustBeHttp.
  ///
  /// In en, this message translates to:
  /// **'Use an http:// or https:// URL.'**
  String get urlMustBeHttp;

  /// No description provided for @urlMissingHost.
  ///
  /// In en, this message translates to:
  /// **'URL is missing a host.'**
  String get urlMissingHost;

  /// No description provided for @invalidJsonResponse.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp did not return a JSON object.'**
  String get invalidJsonResponse;

  /// No description provided for @untitledVideo.
  ///
  /// In en, this message translates to:
  /// **'Untitled video'**
  String get untitledVideo;

  /// No description provided for @untitledItem.
  ///
  /// In en, this message translates to:
  /// **'Untitled item'**
  String get untitledItem;

  /// No description provided for @untitledPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Untitled playlist'**
  String get untitledPlaylist;

  /// No description provided for @interruptedDownload.
  ///
  /// In en, this message translates to:
  /// **'Download was interrupted.'**
  String get interruptedDownload;

  /// Retry counter stored on a queued task.
  ///
  /// In en, this message translates to:
  /// **'Retry {attempt}/{max}: {message}'**
  String retryStatus(int attempt, int max, String message);

  /// No description provided for @downloadCompleteNotification.
  ///
  /// In en, this message translates to:
  /// **'Download complete'**
  String get downloadCompleteNotification;

  /// No description provided for @downloadFailedNotification.
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get downloadFailedNotification;

  /// No description provided for @androidUnsupportedLink.
  ///
  /// In en, this message translates to:
  /// **'This link needs yt-dlp, which cannot run on Android. Use a direct .mp4/.webm/.m4a URL, or download on desktop.'**
  String get androidUnsupportedLink;

  /// Short localized date used in the library list, e.g. '5 Jan 2026'.
  ///
  /// In en, this message translates to:
  /// **'{day} {month} {year}'**
  String dateLabel(int day, String month, int year);

  /// No description provided for @monthJanuary.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get monthJanuary;

  /// No description provided for @monthFebruary.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get monthFebruary;

  /// No description provided for @monthMarch.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get monthMarch;

  /// No description provided for @monthApril.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get monthApril;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJune.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get monthJune;

  /// No description provided for @monthJuly.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get monthJuly;

  /// No description provided for @monthAugust.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get monthAugust;

  /// No description provided for @monthSeptember.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get monthSeptember;

  /// No description provided for @monthOctober.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get monthOctober;

  /// No description provided for @monthNovember.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get monthNovember;

  /// No description provided for @monthDecember.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get monthDecember;

  /// Notification body naming the downloaded file.
  ///
  /// In en, this message translates to:
  /// **'Saved to {fileName}'**
  String savedTo(String fileName);

  /// No description provided for @typeAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get typeAudio;

  /// No description provided for @typeVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get typeVideo;

  /// No description provided for @typeCommand.
  ///
  /// In en, this message translates to:
  /// **'Command'**
  String get typeCommand;

  /// No description provided for @downloadTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get downloadTitleField;

  /// No description provided for @downloadAuthorField.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get downloadAuthorField;

  /// No description provided for @downloadContainer.
  ///
  /// In en, this message translates to:
  /// **'Container'**
  String get downloadContainer;

  /// No description provided for @templatesSection.
  ///
  /// In en, this message translates to:
  /// **'Command templates'**
  String get templatesSection;

  /// No description provided for @embedMetadataOption.
  ///
  /// In en, this message translates to:
  /// **'Embed metadata'**
  String get embedMetadataOption;

  /// No description provided for @embedSubsOption.
  ///
  /// In en, this message translates to:
  /// **'Embed subtitles'**
  String get embedSubsOption;

  /// No description provided for @writeSubsOption.
  ///
  /// In en, this message translates to:
  /// **'Save subtitles'**
  String get writeSubsOption;

  /// No description provided for @addChaptersOption.
  ///
  /// In en, this message translates to:
  /// **'Add chapters'**
  String get addChaptersOption;

  /// No description provided for @embedThumbnailOption.
  ///
  /// In en, this message translates to:
  /// **'Embed thumbnail'**
  String get embedThumbnailOption;

  /// No description provided for @sponsorBlockOption.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock'**
  String get sponsorBlockOption;

  /// No description provided for @networkOptions.
  ///
  /// In en, this message translates to:
  /// **'Network options'**
  String get networkOptions;

  /// No description provided for @cookieProfile.
  ///
  /// In en, this message translates to:
  /// **'Cookies file path'**
  String get cookieProfile;

  /// No description provided for @proxyUrl.
  ///
  /// In en, this message translates to:
  /// **'Proxy URL'**
  String get proxyUrl;

  /// No description provided for @limitRate.
  ///
  /// In en, this message translates to:
  /// **'Limit rate (e.g. 1M)'**
  String get limitRate;

  /// No description provided for @saveForLater.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get saveForLater;

  /// No description provided for @selectAllResults.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAllResults;

  /// No description provided for @invertSelection.
  ///
  /// In en, this message translates to:
  /// **'Invert selection'**
  String get invertSelection;

  /// No description provided for @clearResults.
  ///
  /// In en, this message translates to:
  /// **'Clear results'**
  String get clearResults;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String resultsCount(int count);

  /// No description provided for @downloadSelected.
  ///
  /// In en, this message translates to:
  /// **'Download {count}'**
  String downloadSelected(int count);

  /// No description provided for @failedSearches.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch: {items}'**
  String failedSearches(String items);

  /// No description provided for @allOptions.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get allOptions;

  /// No description provided for @alsoAudioSetting.
  ///
  /// In en, this message translates to:
  /// **'Also download as audio'**
  String get alsoAudioSetting;

  /// No description provided for @archivePath.
  ///
  /// In en, this message translates to:
  /// **'Download archive file'**
  String get archivePath;

  /// No description provided for @audioBitrateSetting.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate (kbps)'**
  String get audioBitrateSetting;

  /// No description provided for @audioFormatSetting.
  ///
  /// In en, this message translates to:
  /// **'Audio format'**
  String get audioFormatSetting;

  /// No description provided for @autoUpdate.
  ///
  /// In en, this message translates to:
  /// **'Auto-update yt-dlp on startup'**
  String get autoUpdate;

  /// No description provided for @bufferSize.
  ///
  /// In en, this message translates to:
  /// **'Buffer size'**
  String get bufferSize;

  /// No description provided for @channelMaster.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get channelMaster;

  /// No description provided for @channelNightly.
  ///
  /// In en, this message translates to:
  /// **'Nightly'**
  String get channelNightly;

  /// No description provided for @channelStable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get channelStable;

  /// No description provided for @checkClipboardSetting.
  ///
  /// In en, this message translates to:
  /// **'Check clipboard for links'**
  String get checkClipboardSetting;

  /// No description provided for @checkNow.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get checkNow;

  /// No description provided for @cleanupCadence.
  ///
  /// In en, this message translates to:
  /// **'Clean up leftover downloads'**
  String get cleanupCadence;

  /// No description provided for @concurrentFragmentsSetting.
  ///
  /// In en, this message translates to:
  /// **'Concurrent fragments'**
  String get concurrentFragmentsSetting;

  /// No description provided for @cookieName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get cookieName;

  /// No description provided for @cookieSaved.
  ///
  /// In en, this message translates to:
  /// **'Cookies saved'**
  String get cookieSaved;

  /// No description provided for @cookiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import cookies for private or age-restricted content'**
  String get cookiesSubtitle;

  /// No description provided for @cookiesTextHint.
  ///
  /// In en, this message translates to:
  /// **'Paste Netscape cookies.txt content'**
  String get cookiesTextHint;

  /// No description provided for @cookiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cookies'**
  String get cookiesTitle;

  /// No description provided for @customHeaders.
  ///
  /// In en, this message translates to:
  /// **'Custom headers (Name: value, one per line)'**
  String get customHeaders;

  /// No description provided for @delayMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum delay between downloads (seconds)'**
  String get delayMax;

  /// No description provided for @delayMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum delay between downloads (seconds)'**
  String get delayMin;

  /// No description provided for @deleteCookie.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteCookie;

  /// No description provided for @downloadCardSections.
  ///
  /// In en, this message translates to:
  /// **'Download card sections'**
  String get downloadCardSections;

  /// No description provided for @downloadCardSectionsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose which sections appear in the download card'**
  String get downloadCardSectionsHint;

  /// No description provided for @downloadSettings.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadSettings;

  /// No description provided for @duplicateArchive.
  ///
  /// In en, this message translates to:
  /// **'Download archive'**
  String get duplicateArchive;

  /// No description provided for @duplicateFullConfig.
  ///
  /// In en, this message translates to:
  /// **'Full configuration'**
  String get duplicateFullConfig;

  /// No description provided for @duplicateModeSetting.
  ///
  /// In en, this message translates to:
  /// **'Prevent duplicate downloads'**
  String get duplicateModeSetting;

  /// No description provided for @duplicateOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get duplicateOff;

  /// No description provided for @duplicateUrlType.
  ///
  /// In en, this message translates to:
  /// **'URL and type'**
  String get duplicateUrlType;

  /// No description provided for @exportCookies.
  ///
  /// In en, this message translates to:
  /// **'Copy cookies'**
  String get exportCookies;

  /// No description provided for @forceIpv4Setting.
  ///
  /// In en, this message translates to:
  /// **'Force IPv4'**
  String get forceIpv4Setting;

  /// No description provided for @formatFilter.
  ///
  /// In en, this message translates to:
  /// **'Format filter'**
  String get formatFilter;

  /// No description provided for @formatFilterSmallest.
  ///
  /// In en, this message translates to:
  /// **'Smallest per resolution'**
  String get formatFilterSmallest;

  /// No description provided for @formatFilterSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get formatFilterSuggested;

  /// No description provided for @formatOrder.
  ///
  /// In en, this message translates to:
  /// **'Format order'**
  String get formatOrder;

  /// No description provided for @formatSettings.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get formatSettings;

  /// No description provided for @geoBypassSetting.
  ///
  /// In en, this message translates to:
  /// **'Geo bypass'**
  String get geoBypassSetting;

  /// No description provided for @hideThumbnails.
  ///
  /// In en, this message translates to:
  /// **'Hide thumbnails'**
  String get hideThumbnails;

  /// No description provided for @importCookiesClipboard.
  ///
  /// In en, this message translates to:
  /// **'Import cookies from clipboard'**
  String get importCookiesClipboard;

  /// No description provided for @logDownloadsSetting.
  ///
  /// In en, this message translates to:
  /// **'Log every download'**
  String get logDownloadsSetting;

  /// No description provided for @logsCleared.
  ///
  /// In en, this message translates to:
  /// **'Logs cleared'**
  String get logsCleared;

  /// No description provided for @logsTitle.
  ///
  /// In en, this message translates to:
  /// **'Download logs'**
  String get logsTitle;

  /// No description provided for @logWrap.
  ///
  /// In en, this message translates to:
  /// **'Wrap text'**
  String get logWrap;

  /// No description provided for @matchFiltersSetting.
  ///
  /// In en, this message translates to:
  /// **'Match filter (yt-dlp)'**
  String get matchFiltersSetting;

  /// No description provided for @maxDownloadsSetting.
  ///
  /// In en, this message translates to:
  /// **'Maximum downloads'**
  String get maxDownloadsSetting;

  /// No description provided for @maxSleepIntervalSetting.
  ///
  /// In en, this message translates to:
  /// **'Maximum sleep interval (seconds)'**
  String get maxSleepIntervalSetting;

  /// No description provided for @meteredGuard.
  ///
  /// In en, this message translates to:
  /// **'Wait for Wi-Fi on metered networks'**
  String get meteredGuard;

  /// No description provided for @mtimeSetting.
  ///
  /// In en, this message translates to:
  /// **'Use Last-Modified as file time'**
  String get mtimeSetting;

  /// No description provided for @networkSettings.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkSettings;

  /// No description provided for @newCookie.
  ///
  /// In en, this message translates to:
  /// **'New cookie'**
  String get newCookie;

  /// No description provided for @newSource.
  ///
  /// In en, this message translates to:
  /// **'New source'**
  String get newSource;

  /// No description provided for @noCookies.
  ///
  /// In en, this message translates to:
  /// **'No cookies imported'**
  String get noCookies;

  /// No description provided for @noLogs.
  ///
  /// In en, this message translates to:
  /// **'No logs yet'**
  String get noLogs;

  /// No description provided for @noSources.
  ///
  /// In en, this message translates to:
  /// **'No observed sources'**
  String get noSources;

  /// No description provided for @pauseSource.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseSource;

  /// No description provided for @playlistItemsSetting.
  ///
  /// In en, this message translates to:
  /// **'Playlist items (e.g. 1-5)'**
  String get playlistItemsSetting;

  /// No description provided for @preferredSearchEngine.
  ///
  /// In en, this message translates to:
  /// **'Preferred search engine'**
  String get preferredSearchEngine;

  /// No description provided for @preferredType.
  ///
  /// In en, this message translates to:
  /// **'Preferred download type'**
  String get preferredType;

  /// No description provided for @processingSettings.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processingSettings;

  /// No description provided for @rememberType.
  ///
  /// In en, this message translates to:
  /// **'Remember last download type'**
  String get rememberType;

  /// No description provided for @remuxOnlySetting.
  ///
  /// In en, this message translates to:
  /// **'Remux instead of recode'**
  String get remuxOnlySetting;

  /// No description provided for @rescanSource.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get rescanSource;

  /// No description provided for @resetSection.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetSection;

  /// No description provided for @resumeSource.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeSource;

  /// No description provided for @scheduleWindowSetting.
  ///
  /// In en, this message translates to:
  /// **'Only download during a time window'**
  String get scheduleWindowSetting;

  /// No description provided for @searchCount.
  ///
  /// In en, this message translates to:
  /// **'Results per search'**
  String get searchCount;

  /// No description provided for @setPermissions.
  ///
  /// In en, this message translates to:
  /// **'set permissions'**
  String get setPermissions;

  /// No description provided for @showDownloadCardSetting.
  ///
  /// In en, this message translates to:
  /// **'Show download card'**
  String get showDownloadCardSetting;

  /// No description provided for @skipBacklog.
  ///
  /// In en, this message translates to:
  /// **'Skip current backlog'**
  String get skipBacklog;

  /// No description provided for @sleepIntervalSetting.
  ///
  /// In en, this message translates to:
  /// **'Sleep interval (seconds)'**
  String get sleepIntervalSetting;

  /// No description provided for @socketTimeoutSetting.
  ///
  /// In en, this message translates to:
  /// **'Socket timeout (seconds)'**
  String get socketTimeoutSetting;

  /// No description provided for @sourceConfig.
  ///
  /// In en, this message translates to:
  /// **'Source configuration'**
  String get sourceConfig;

  /// No description provided for @sourceEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every N days'**
  String get sourceEveryDays;

  /// No description provided for @sourceEveryHours.
  ///
  /// In en, this message translates to:
  /// **'Every N hours'**
  String get sourceEveryHours;

  /// No description provided for @sourceEveryWeeks.
  ///
  /// In en, this message translates to:
  /// **'Every N weeks'**
  String get sourceEveryWeeks;

  /// No description provided for @sourceGetNewOnly.
  ///
  /// In en, this message translates to:
  /// **'Get new uploads only'**
  String get sourceGetNewOnly;

  /// No description provided for @sourceNextRun.
  ///
  /// In en, this message translates to:
  /// **'Next: {value}'**
  String sourceNextRun(String value);

  /// No description provided for @sourcePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get sourcePaused;

  /// No description provided for @sourceProcessed.
  ///
  /// In en, this message translates to:
  /// **'{count} processed'**
  String sourceProcessed(int count);

  /// No description provided for @sourceRetryMissing.
  ///
  /// In en, this message translates to:
  /// **'Retry missing downloads'**
  String get sourceRetryMissing;

  /// No description provided for @sourceRuns.
  ///
  /// In en, this message translates to:
  /// **'{count} runs'**
  String sourceRuns(int count);

  /// No description provided for @sourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Observe sources'**
  String get sourcesTitle;

  /// No description provided for @sourceSync.
  ///
  /// In en, this message translates to:
  /// **'Sync with source'**
  String get sourceSync;

  /// No description provided for @sourceUrl.
  ///
  /// In en, this message translates to:
  /// **'Source URL'**
  String get sourceUrl;

  /// No description provided for @sponsorBlockApi.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock API URL'**
  String get sponsorBlockApi;

  /// No description provided for @sponsorBlockCategories.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock categories'**
  String get sponsorBlockCategories;

  /// No description provided for @subLanguages.
  ///
  /// In en, this message translates to:
  /// **'Subtitle languages'**
  String get subLanguages;

  /// No description provided for @subtitleFormat.
  ///
  /// In en, this message translates to:
  /// **'Subtitle format'**
  String get subtitleFormat;

  /// No description provided for @thumbnailFormatSetting.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail format'**
  String get thumbnailFormatSetting;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'New: {version}'**
  String updateAvailable(String version);

  /// No description provided for @updateChannel.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp update channel'**
  String get updateChannel;

  /// No description provided for @updateFormatsOnOpen.
  ///
  /// In en, this message translates to:
  /// **'Update formats when opening the card'**
  String get updateFormatsOnOpen;

  /// No description provided for @updateWhileDownloading.
  ///
  /// In en, this message translates to:
  /// **'Update yt-dlp while downloading'**
  String get updateWhileDownloading;

  /// No description provided for @updatingSettings.
  ///
  /// In en, this message translates to:
  /// **'Updating'**
  String get updatingSettings;

  /// No description provided for @useCookiesSetting.
  ///
  /// In en, this message translates to:
  /// **'Use cookies'**
  String get useCookiesSetting;

  /// No description provided for @userAgent.
  ///
  /// In en, this message translates to:
  /// **'User-Agent'**
  String get userAgent;

  /// No description provided for @videoFormatSetting.
  ///
  /// In en, this message translates to:
  /// **'Video format'**
  String get videoFormatSetting;

  /// No description provided for @windowEnd.
  ///
  /// In en, this message translates to:
  /// **'Window end (HH:mm)'**
  String get windowEnd;

  /// No description provided for @windowStart.
  ///
  /// In en, this message translates to:
  /// **'Window start (HH:mm)'**
  String get windowStart;

  /// No description provided for @writeAutoSubsSetting.
  ///
  /// In en, this message translates to:
  /// **'Save automatic subtitles'**
  String get writeAutoSubsSetting;

  /// No description provided for @writeDescriptionSetting.
  ///
  /// In en, this message translates to:
  /// **'Save description'**
  String get writeDescriptionSetting;

  /// No description provided for @writeThumbnailSetting.
  ///
  /// In en, this message translates to:
  /// **'Save thumbnail'**
  String get writeThumbnailSetting;

  /// No description provided for @savedDownloads.
  ///
  /// In en, this message translates to:
  /// **'Saved downloads'**
  String get savedDownloads;

  /// No description provided for @selectBetween.
  ///
  /// In en, this message translates to:
  /// **'Select between'**
  String get selectBetween;

  /// No description provided for @reverseList.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get reverseList;

  /// No description provided for @exportTemplates.
  ///
  /// In en, this message translates to:
  /// **'Export templates'**
  String get exportTemplates;

  /// No description provided for @importTemplates.
  ///
  /// In en, this message translates to:
  /// **'Import templates'**
  String get importTemplates;

  /// No description provided for @templatesExported.
  ///
  /// In en, this message translates to:
  /// **'Templates copied to clipboard'**
  String get templatesExported;

  /// No description provided for @templatesImported.
  ///
  /// In en, this message translates to:
  /// **'Templates imported'**
  String get templatesImported;

  /// No description provided for @templatesImportInvalid.
  ///
  /// In en, this message translates to:
  /// **'Clipboard does not contain valid templates'**
  String get templatesImportInvalid;

  /// No description provided for @writeInfoJsonSetting.
  ///
  /// In en, this message translates to:
  /// **'Write info JSON'**
  String get writeInfoJsonSetting;

  /// No description provided for @splitChaptersSetting.
  ///
  /// In en, this message translates to:
  /// **'Split by chapters'**
  String get splitChaptersSetting;

  /// No description provided for @cookiesFromBrowser.
  ///
  /// In en, this message translates to:
  /// **'Cookies from browser (e.g. firefox)'**
  String get cookiesFromBrowser;

  /// No description provided for @usernameSetting.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameSetting;

  /// No description provided for @passwordSetting.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordSetting;

  /// No description provided for @videoPasswordSetting.
  ///
  /// In en, this message translates to:
  /// **'Video password'**
  String get videoPasswordSetting;

  /// No description provided for @extractorArgsSetting.
  ///
  /// In en, this message translates to:
  /// **'Extractor arguments (e.g. youtube:player_client=web)'**
  String get extractorArgsSetting;

  /// No description provided for @youtubePlayerClient.
  ///
  /// In en, this message translates to:
  /// **'YouTube player client'**
  String get youtubePlayerClient;

  /// No description provided for @abortOnErrorSetting.
  ///
  /// In en, this message translates to:
  /// **'Abort on error'**
  String get abortOnErrorSetting;

  /// No description provided for @overwritesSetting.
  ///
  /// In en, this message translates to:
  /// **'Overwrite existing files'**
  String get overwritesSetting;

  /// No description provided for @terminalTitle.
  ///
  /// In en, this message translates to:
  /// **'Terminal'**
  String get terminalTitle;

  /// No description provided for @terminalUrl.
  ///
  /// In en, this message translates to:
  /// **'URL (optional)'**
  String get terminalUrl;

  /// No description provided for @terminalArgsHint.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp arguments'**
  String get terminalArgsHint;

  /// No description provided for @terminalRun.
  ///
  /// In en, this message translates to:
  /// **'Run command'**
  String get terminalRun;

  /// No description provided for @terminalOutput.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get terminalOutput;

  /// No description provided for @terminalInsertTemplate.
  ///
  /// In en, this message translates to:
  /// **'Insert template'**
  String get terminalInsertTemplate;

  /// No description provided for @terminalEmpty.
  ///
  /// In en, this message translates to:
  /// **'No output yet'**
  String get terminalEmpty;

  /// No description provided for @downloadSections.
  ///
  /// In en, this message translates to:
  /// **'Sections (e.g. *10:15-inf, one per line)'**
  String get downloadSections;

  /// No description provided for @forceKeyframesSetting.
  ///
  /// In en, this message translates to:
  /// **'Force keyframes at cuts'**
  String get forceKeyframesSetting;

  /// No description provided for @cropSetting.
  ///
  /// In en, this message translates to:
  /// **'Crop (width:height:x:y)'**
  String get cropSetting;

  /// No description provided for @liveFromStartSetting.
  ///
  /// In en, this message translates to:
  /// **'Live from start'**
  String get liveFromStartSetting;

  /// No description provided for @waitForVideoSetting.
  ///
  /// In en, this message translates to:
  /// **'Wait for scheduled stream'**
  String get waitForVideoSetting;

  /// No description provided for @waitForVideoMin.
  ///
  /// In en, this message translates to:
  /// **'Min wait (minutes)'**
  String get waitForVideoMin;

  /// No description provided for @waitForVideoMax.
  ///
  /// In en, this message translates to:
  /// **'Max wait (minutes)'**
  String get waitForVideoMax;

  /// No description provided for @customChannels.
  ///
  /// In en, this message translates to:
  /// **'Custom update channels'**
  String get customChannels;

  /// No description provided for @customChannelHint.
  ///
  /// In en, this message translates to:
  /// **'Use a fork or mirror repository (owner/repo)'**
  String get customChannelHint;

  /// No description provided for @addChannel.
  ///
  /// In en, this message translates to:
  /// **'Add channel'**
  String get addChannel;

  /// No description provided for @channelName.
  ///
  /// In en, this message translates to:
  /// **'Channel name'**
  String get channelName;

  /// No description provided for @channelRepo.
  ///
  /// In en, this message translates to:
  /// **'GitHub repository'**
  String get channelRepo;

  /// No description provided for @deleteChannel.
  ///
  /// In en, this message translates to:
  /// **'Delete channel'**
  String get deleteChannel;

  /// No description provided for @exportBackupClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy backup'**
  String get exportBackupClipboard;

  /// No description provided for @importBackupClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste backup'**
  String get importBackupClipboard;

  /// No description provided for @backupCopied.
  ///
  /// In en, this message translates to:
  /// **'Backup copied to clipboard'**
  String get backupCopied;

  /// No description provided for @backupImportInvalid.
  ///
  /// In en, this message translates to:
  /// **'Clipboard does not contain a valid backup'**
  String get backupImportInvalid;

  /// Semantic label for the draggable divider between the primary and supporting panes on wide windows.
  ///
  /// In en, this message translates to:
  /// **'Resize supporting pane'**
  String get paneResizeHandle;

  /// Current width of the resizable supporting pane.
  ///
  /// In en, this message translates to:
  /// **'Pane width: {width} pixels'**
  String paneWidth(int width);

  /// No description provided for @collapsePane.
  ///
  /// In en, this message translates to:
  /// **'Collapse supporting pane'**
  String get collapsePane;

  /// No description provided for @expandPane.
  ///
  /// In en, this message translates to:
  /// **'Expand supporting pane'**
  String get expandPane;

  /// No description provided for @railModeSetting.
  ///
  /// In en, this message translates to:
  /// **'Navigation rail'**
  String get railModeSetting;

  /// No description provided for @railModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get railModeAuto;

  /// No description provided for @railModeCollapsed.
  ///
  /// In en, this message translates to:
  /// **'Always collapsed'**
  String get railModeCollapsed;

  /// No description provided for @railModeExpanded.
  ///
  /// In en, this message translates to:
  /// **'Always expanded'**
  String get railModeExpanded;

  /// No description provided for @sideSheetPickerSetting.
  ///
  /// In en, this message translates to:
  /// **'Side-sheet format picker on wide windows'**
  String get sideSheetPickerSetting;

  /// No description provided for @toggleNavigationRail.
  ///
  /// In en, this message translates to:
  /// **'Show or hide navigation labels'**
  String get toggleNavigationRail;

  /// No description provided for @resetPaneWidth.
  ///
  /// In en, this message translates to:
  /// **'Reset pane width'**
  String get resetPaneWidth;

  /// No description provided for @searching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searching;

  /// No description provided for @sourceInterval.
  ///
  /// In en, this message translates to:
  /// **'Repeat every (N)'**
  String get sourceInterval;

  /// No description provided for @sourceWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Days of week'**
  String get sourceWeekdays;

  /// No description provided for @sourceDayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Day of month (0 = any)'**
  String get sourceDayOfMonth;

  /// No description provided for @sourceMaxRuns.
  ///
  /// In en, this message translates to:
  /// **'Maximum runs (0 = unlimited)'**
  String get sourceMaxRuns;

  /// No description provided for @deleteSource.
  ///
  /// In en, this message translates to:
  /// **'Delete source'**
  String get deleteSource;

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySun;

  /// No description provided for @cardSectionAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio options'**
  String get cardSectionAudio;

  /// No description provided for @cardSectionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video options'**
  String get cardSectionVideo;

  /// No description provided for @cookiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Paste cookie content first'**
  String get cookiesEmpty;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates'**
  String get updateCheckFailed;

  /// Reported when one or more temporary files could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Could not delete {count} file(s)'**
  String filesClearFailed(int count);

  /// No description provided for @shareInspectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load details for this link'**
  String get shareInspectFailed;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @increaseFontSize.
  ///
  /// In en, this message translates to:
  /// **'Increase text size'**
  String get increaseFontSize;

  /// No description provided for @decreaseFontSize.
  ///
  /// In en, this message translates to:
  /// **'Decrease text size'**
  String get decreaseFontSize;

  /// No description provided for @clearSchedule.
  ///
  /// In en, this message translates to:
  /// **'Clear schedule'**
  String get clearSchedule;

  /// No description provided for @clearLogs.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get clearLogs;

  /// No description provided for @clearLogsBody.
  ///
  /// In en, this message translates to:
  /// **'All download logs will be deleted. This cannot be undone.'**
  String get clearLogsBody;

  /// No description provided for @noFormats.
  ///
  /// In en, this message translates to:
  /// **'No formats available'**
  String get noFormats;

  /// No description provided for @noPlaylistEntries.
  ///
  /// In en, this message translates to:
  /// **'No playable entries in this playlist'**
  String get noPlaylistEntries;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load'**
  String get loadFailed;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this item?'**
  String get confirmDelete;

  /// No description provided for @recentCompletions.
  ///
  /// In en, this message translates to:
  /// **'Recently completed'**
  String get recentCompletions;

  /// No description provided for @contrastLevel.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get contrastLevel;

  /// No description provided for @contrastStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get contrastStandard;

  /// No description provided for @contrastMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get contrastMedium;

  /// No description provided for @contrastHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get contrastHigh;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filtersLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filtersLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
