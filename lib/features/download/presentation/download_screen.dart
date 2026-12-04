import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/deep_link.dart';
import '../../../core/providers.dart';
import '../../../core/format.dart';
import '../../../core/l10n.dart';
import '../../../core/platform.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/url_validation.dart';
import '../../../shared/connected_button_group.dart';
import '../../library/presentation/library_actions.dart';
import '../../../shared/pane_drag_handle.dart';
import '../../../shared/spring_in.dart';
import '../../../shared/state_view.dart';
import '../../../shared/video_thumbnail.dart';
import '../../settings/application/settings_controller.dart';
import '../application/download_controller.dart';
import '../data/download_config.dart';
import '../data/download_task.dart';
import '../data/video_info.dart';
import 'widgets/active_download_card.dart';
import 'widgets/download_card.dart';
import 'widgets/format_picker.dart';
import 'widgets/failed_fetches_sheet.dart';
import 'widgets/playlist_picker.dart';

/// Design decision (not in M3): playlist batches use a shared preset because
/// inspecting each entry separately would spawn one yt-dlp process per video.
List<FormatOption> _playlistFormats(AppLocalizations l10n) => [
  FormatOption(
    id: 'bestvideo+bestaudio/best',
    label: l10n.formatBest,
    extension: 'mp4',
    tier: 'best',
  ),
  FormatOption(
    id: 'bestvideo[height<=1080]+bestaudio/best',
    label: '1080p',
    extension: 'mp4',
    tier: 'video',
  ),
  FormatOption(
    id: 'bestvideo[height<=720]+bestaudio/best',
    label: '720p',
    extension: 'mp4',
    tier: 'video',
  ),
  FormatOption(
    id: 'bestaudio/best',
    label: l10n.formatAudio,
    extension: 'm4a',
    tier: 'audio',
  ),
];

class DownloadScreen extends ConsumerStatefulWidget {
  const DownloadScreen({super.key, this.initialUrl});

  /// Pre-fills the URL field from an incoming deep link or share intent.
  final String? initialUrl;

  @override
  ConsumerState<DownloadScreen> createState() => _DownloadScreenState();
}

class _DownloadScreenState extends ConsumerState<DownloadScreen>
    with WidgetsBindingObserver {
  final _urlController = TextEditingController();
  FormatOption? _selectedFormat;
  bool _isPlaylist = false;

  FormatOption? _playlistFormat;
  String _extraArgs = '';
  final String _filenameTemplate = '';
  bool _selectionMode = false;
  final Set<String> _selectedResults = <String>{};

  /// Resolved lazily in build so the localized preset labels follow the
  /// active locale (and so inherited widgets are not read from initState).
  FormatOption get _playlistSelection =>
      _playlistFormat ?? _playlistFormats(l10nOf(context)).first;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final url = widget.initialUrl?.trim();
    if (url != null && url.isNotEmpty) {
      _urlController.text = url;
      _isPlaylist = UrlValidation.looksLikePlaylist(url);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _urlController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    if (!ref.read(settingsProvider).behavior.checkClipboard) return;
    if (_urlController.text.trim().isNotEmpty) return;
    unawaited(() async {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final text = data?.text?.trim();
      if (text == null || text.isEmpty) return;
      if (UrlValidation.validate(text) != null) return;
      if (!mounted) return;
      setState(() {
        _urlController.text = text;
        _isPlaylist = UrlValidation.looksLikePlaylist(text);
      });
    }());
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text != null && text.isNotEmpty) {
      setState(() {
        _urlController.text = text;
        _isPlaylist = UrlValidation.looksLikePlaylist(text);
      });
    }
  }

  Future<void> _inspect() async {
    final text = _urlController.text.trim();
    if (text.isEmpty) return;
    FocusScope.of(context).unfocus();
    final controller = ref.read(downloadControllerProvider.notifier);
    if (_isPlaylist) {
      await controller.inspect(text, playlist: true);
      controller.addToSearchHistory(text);
      return;
    }
    // Video mode accepts links, queries and whole batches (one per line),
    // matching ytdlnis's search bar.
    await controller.search(text);
  }

  Future<void> _quickDownload() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;
    final settings = ref.read(settingsProvider);
    if (!settings.quickDownloadMode) return;
    final l10n = l10nOf(context);
    final bestFormat = FormatOption(
      id: 'bestvideo+bestaudio/best',
      label: l10n.formatBestQuality,
      extension: 'mp4',
      tier: 'best',
    );
    FocusScope.of(context).unfocus();

    // Check for duplicate (Phase 1).
    final controller = ref.read(downloadControllerProvider.notifier);
    final existing = await controller.findDuplicate(url);
    if (existing != null && mounted) {
      await _showDuplicateDialog(existing, () async {
        await controller.start(
          url: url,
          format: bestFormat,
          title: url,
          thumbnailUrl: null,
          filenameTemplate: settings.filenameTemplate,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10nOf(context).downloadStarted)),
          );
        }
      });
      return;
    }

    final taskId = await controller.start(
      url: url,
      format: bestFormat,
      title: url,
      thumbnailUrl: null,
      filenameTemplate: settings.filenameTemplate,
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(l10nOf(context).downloadStarted),
            action: taskId == null
                ? null
                : SnackBarAction(
                    label: l10nOf(context).undo,
                    onPressed: () => unawaited(controller.cancel(taskId)),
                  ),
          ),
        );
    }
    // Add to search history (Phase 1).
    controller.addToSearchHistory(url);
  }

  FormatOption _formatFor(VideoInfo info) =>
      _selectedFormat ??
      FormatOption(
        id: 'bestvideo+bestaudio/best',
        label: l10nOf(context).formatBestQuality,
        extension: 'mp4',
        tier: 'best',
      );

  Future<void> _download(
    VideoInfo info, {
    String? urlOverride,
    bool forceCard = false,
    bool audio = false,
  }) async {
    final settings = ref.read(settingsProvider);
    final controller = ref.read(downloadControllerProvider.notifier);
    final url = urlOverride ?? _urlController.text.trim();
    final defaultFormat = audio
        ? FormatOption(
            id: 'bestaudio/best',
            label: l10nOf(context).formatAudio,
            extension: 'm4a',
            tier: 'audio',
            hasVideo: false,
            hasAudio: true,
          )
        : _formatFor(info);
    var baseConfig = DownloadConfig.fromSettings(settings).copyWith(
      filenameTemplate: _filenameTemplate.isNotEmpty
          ? _filenameTemplate
          : settings.filenameTemplate,
      extraArgs: _extraArgs,
      formatId: defaultFormat.id,
      type: audio ? 'audio' : 'video',
    );
    if (settings.behavior.showDownloadCard || forceCard) {
      final plan = await showDownloadCard(
        context,
        info: info,
        initial: baseConfig,
        format: defaultFormat,
      );
      if (plan == null || !mounted) return;
      baseConfig = plan.config;
      if (plan.save) {
        await controller.start(
          url: url,
          format: plan.format,
          title: plan.config.title.isNotEmpty ? plan.config.title : info.title,
          thumbnailUrl: info.thumbnailUrl,
          config: plan.config,
          saved: true,
        );
        return;
      }
      await _startConfigured(
        info: info,
        url: url,
        format: plan.format,
        config: baseConfig,
        scheduledAt: plan.scheduledAt,
      );
      return;
    }
    await _startConfigured(
      info: info,
      url: url,
      format: defaultFormat,
      config: baseConfig,
    );
  }

  Future<void> _startConfigured({
    required VideoInfo info,
    required String url,
    required FormatOption format,
    required DownloadConfig config,
    DateTime? scheduledAt,
  }) async {
    final controller = ref.read(downloadControllerProvider.notifier);
    final existing = await controller.findDuplicate(
      url,
      config: config,
      formatId: format.id,
    );
    Future<void> start() async {
      final taskId = await controller.start(
        url: url,
        format: format,
        title: config.title.isNotEmpty ? config.title : info.title,
        thumbnailUrl: info.thumbnailUrl,
        extraArgs: config.extraArgs,
        filenameTemplate: config.filenameTemplate,
        config: config,
      );
      if (taskId != null && scheduledAt != null) {
        await controller.schedule(taskId, scheduledAt);
      }
      if (config.processing.alsoDownloadAudio && mounted) {
        await controller.start(
          url: url,
          format: FormatOption(
            id: 'bestaudio/best',
            label: l10nOf(context).formatAudio,
            extension: 'm4a',
            tier: 'audio',
          ),
          title:
              '${config.title.isNotEmpty ? config.title : info.title} (audio)',
          thumbnailUrl: info.thumbnailUrl,
          config: config,
          companionTaskId: taskId,
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10nOf(context).downloadStarted)),
        );
      }
    }

    if (existing != null && mounted) {
      await _showDuplicateDialog(existing, start);
      return;
    }
    await start();
  }

  Future<void> _showDuplicateDialog(
    DownloadTask existing,
    VoidCallback onDownloadAnyway,
  ) async {
    final l10n = l10nOf(context);
    final isInQueue = existing.status != DownloadStatus.completed;

    await showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.duplicateDownloadTitle),
        content: Text(
          l10n.duplicateDownloadBody(
            isInQueue
                ? l10n.duplicateDownloadQueue
                : l10n.duplicateDownloadLibrary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          if (isInQueue)
            FilledButton.tonal(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // Resume existing task
                ref
                    .read(downloadControllerProvider.notifier)
                    .retry(existing.id);
              },
              child: Text(l10n.resumeExisting),
            ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onDownloadAnyway();
            },
            child: Text(l10n.downloadAnyway),
          ),
        ],
      ),
    );
  }

  Future<void> _changeFormat(VideoInfo info) async {
    final picked = await showFormatPicker(
      context,
      info,
      selected: _formatFor(info),
      onExtraArgsChanged: (value) => setState(() => _extraArgs = value),
    );
    if (picked != null && mounted) setState(() => _selectedFormat = picked);
  }

  /// Shows the failed-fetches bottom sheet for a playlist.
  void _showFailedFetches(PlaylistInfo playlist) {
    showFailedFetchesSheet(
      context,
      playlist: playlist,
      onRetry: (entry) async {
        final url = entry.url.isNotEmpty
            ? entry.url
            : 'https://www.youtube.com/watch?v=${entry.id}';
        await ref
            .read(downloadControllerProvider.notifier)
            .inspect(url, playlist: false);
      },
      onRetryAll: () async {
        for (final entry in playlist.failedEntries) {
          final url = entry.url.isNotEmpty
              ? entry.url
              : 'https://www.youtube.com/watch?v=${entry.id}';
          await ref
              .read(downloadControllerProvider.notifier)
              .inspect(url, playlist: false);
        }
      },
    );
  }

  /// Deletes a task and offers an undo SnackBar.
  /// "My design decision (not in M3)": undo restores the task at its original
  /// queue position via DownloadController.restore.
  void _deleteWithUndo(DownloadTask task, int index) {
    final controller = ref.read(downloadControllerProvider.notifier);
    final l10n = l10nOf(context);
    unawaited(controller.delete(task.id));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.downloadDeleted),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => unawaited(controller.restore(task, index)),
          ),
        ),
      );
  }

  Future<void> _showSchedulePicker(DownloadTask task) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(hours: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now.add(const Duration(hours: 1))),
    );
    if (time == null || !mounted) return;
    final scheduled = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (!scheduled.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10nOf(context).scheduleInPast)));
      return;
    }
    await ref
        .read(downloadControllerProvider.notifier)
        .schedule(task.id, scheduled);
  }

  Future<void> _queuePlaylist(PlaylistInfo playlist) async {
    final entries = await showPlaylistPicker(context, playlist);
    if (entries == null || entries.isEmpty || !mounted) return;
    await ref
        .read(downloadControllerProvider.notifier)
        .startBatch(
          playlist: playlist,
          entries: entries,
          format: _playlistSelection,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10nOf(context).downloadsQueued(entries.length)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(downloadControllerProvider);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = l10nOf(context);
    // Warm-start share/View intents arrive while this screen is alive.
    ref.listen(incomingLinkProvider, (previous, next) {
      final url = switch (next) {
        AsyncData(:final value) => value,
        _ => null,
      };
      if (url == null) return;
      _urlController.text = url;
      final playlist = UrlValidation.looksLikePlaylist(url);
      if (playlist != _isPlaylist) setState(() => _isPlaylist = playlist);
    });

    final settings = ref.watch(settingsProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= AppTokens.wideBreakpoint;
        final large = constraints.maxWidth >= AppTokens.largeBreakpoint;
        final margin = wide ? AppTokens.wideMargin : AppTokens.compactMargin;
        // Fixed-and-flexible layout (M3, layout.md): the supporting pane is
        // 360dp at expanded and 412dp at large, but never squeezes the primary
        // form at the low end of the expanded range.
        final availableWidth =
            constraints.maxWidth - 2 * margin - AppTokens.paneSpacer;
        // M3 (layout.md): fixed pane 360dp at expanded, 412dp at large, with a
        // 24dp spacer. "My design decision (not in M3)": the pane can be
        // dragged, snapped and fully collapsed, and that choice is persisted.
        final defaultPaneWidth = large
            ? AppTokens.fixedPaneWidthLarge
            : AppTokens.supportingPaneWidth;
        final paneMax = math.min(
          availableWidth - AppTokens.paneMinPrimaryWidth,
          availableWidth * AppTokens.supportingPaneMaxFraction,
        );
        final collapsed = wide && settings.supportingPaneCollapsed;
        final paneWidth = collapsed
            ? 0.0
            : math.min(
                math.max(
                  settings.supportingPaneWidth ?? defaultPaneWidth,
                  AppTokens.paneMinWidth,
                ),
                paneMax,
              );
        final activeTasks = state.tasks
            .where((task) => task.status != DownloadStatus.completed)
            .toList();

        return Scaffold(
          floatingActionButton:
              settings.quickDownloadMode &&
                  _urlController.text.trim().isNotEmpty
              ? FloatingActionButton.extended(
                  onPressed: _quickDownload,
                  icon: const Icon(Icons.flash_on),
                  label: Text(l10n.quickDownload),
                  tooltip: l10n.quickDownloadTooltip,
                  backgroundColor: scheme.tertiaryContainer,
                  foregroundColor: scheme.onTertiaryContainer,
                )
              : null,
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppBar(
                automaticallyImplyLeading: false,
                title: Text(l10n.download),
                backgroundColor: scheme.surface,
                surfaceTintColor: Colors.transparent,
                actions: [
                  if (state.inspectedPlaylist != null &&
                      state.inspectedPlaylist!.failedEntries.isNotEmpty)
                    FailedFetchesBadge(
                      count: state.inspectedPlaylist!.failedEntries.length,
                      onTap: () => _showFailedFetches(state.inspectedPlaylist!),
                    ),
                  PopupMenuButton<String>(
                    tooltip: l10n.queueActions,
                    onSelected: (value) {
                      final controller = ref.read(
                        downloadControllerProvider.notifier,
                      );
                      switch (value) {
                        case 'pause':
                          unawaited(controller.pauseAll());
                        case 'resume':
                          unawaited(controller.resumeAll());
                        case 'clear':
                          unawaited(controller.clearCompleted());
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(value: 'pause', child: Text(l10n.pauseAll)),
                      PopupMenuItem(
                        value: 'resume',
                        child: Text(l10n.resumeAll),
                      ),
                      PopupMenuItem(
                        value: 'clear',
                        child: Text(l10n.clearCompleted),
                      ),
                    ],
                  ),
                  if (settings.incognitoMode)
                    Tooltip(
                      message: l10n.incognitoMode,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.visibility_off,
                          color: scheme.tertiary,
                          size: 20,
                        ),
                      ),
                    ),
                  IconButton(
                    tooltip: l10n.settings,
                    icon: const Icon(Icons.settings_outlined),
                    onPressed: () => context.go('/settings'),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: margin),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: AppTokens.primaryPaneMaxWidth,
                                  ),
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.only(bottom: 24),
                                    child: _primaryPane(
                                      state,
                                      info: state.inspected,
                                      wide: wide,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (collapsed)
                              Tooltip(
                                message: l10n.expandPane,
                                child: IconButton(
                                  icon: const Icon(Icons.chevron_left),
                                  onPressed: () => unawaited(
                                    ref
                                        .read(settingsProvider.notifier)
                                        .toggleSupportingPane(),
                                  ),
                                ),
                              )
                            else ...[
                              PaneDragHandle(
                                paneWidth: paneWidth,
                                minWidth: AppTokens.paneMinWidth,
                                maxWidth: paneMax,
                                label: l10n.paneResizeHandle,
                                widthLabel: l10n.paneWidth(paneWidth.round()),
                                onWidthChanged: (width) => unawaited(
                                  ref
                                      .read(settingsProvider.notifier)
                                      .setSupportingPaneWidth(width),
                                ),
                                onResizeEnd: () {
                                  final notifier = ref.read(
                                    settingsProvider.notifier,
                                  );
                                  final current =
                                      ref
                                          .read(settingsProvider)
                                          .supportingPaneWidth ??
                                      defaultPaneWidth;
                                  final snapped = AppTokens.snapPaneWidth(
                                    width: current,
                                    defaultWidth: defaultPaneWidth,
                                    maxWidth: paneMax,
                                  );
                                  if ((snapped - current).abs() > 0.5) {
                                    unawaited(
                                      notifier.setSupportingPaneWidth(snapped),
                                    );
                                  }
                                },
                                onToggle: () => unawaited(
                                  ref
                                      .read(settingsProvider.notifier)
                                      .toggleSupportingPane(),
                                ),
                              ),
                              SizedBox(
                                width: paneWidth,
                                child: SingleChildScrollView(
                                  padding: const EdgeInsets.only(bottom: 24),
                                  child: _activityPane(activeTasks),
                                ),
                              ),
                            ],
                          ],
                        )
                      : SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _primaryPane(
                                state,
                                info: state.inspected,
                                wide: wide,
                              ),
                              const SizedBox(height: 24),
                              _activityPane(activeTasks),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _primaryPane(
    DownloadState state, {
    required VideoInfo? info,
    required bool wide,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = l10nOf(context);
    final playlist = state.inspectedPlaylist;
    final settings = ref.watch(settingsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        // Hero container: 28dp outer radius, 16dp padding, 12dp inner field
        // (inner = outer - padding, M3 optical roundness rule).
        Container(
          padding: const EdgeInsets.all(AppTokens.urlContainerPadding),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppTokens.urlContainerRadius),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.downloadAVideo,
                style:
                    (wide
                            ? AppType.displaySmallEmphasized
                            : AppType.headlineSmallEmphasized)
                        .copyWith(color: scheme.onSurface),
              ),
              const SizedBox(height: 4),
              Text(
                AppPlatform.isAndroid
                    ? l10n.pasteDirectLinkAndroid
                    : l10n.pasteSiteLinkDesktop,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              ConnectedButtonGroup<String>(
                options: [('video', l10n.video), ('playlist', l10n.playlist)],
                selected: _isPlaylist ? 'playlist' : 'video',
                onChanged: (value) =>
                    setState(() => _isPlaylist = value == 'playlist'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _urlController,
                focusNode: ref.watch(urlFieldFocusProvider),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _inspect(),
                decoration: InputDecoration(
                  labelText: _isPlaylist ? l10n.playlistUrl : l10n.videoUrl,
                  hintText: l10n.urlHint,
                  prefixIcon: const Icon(Icons.link),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppTokens.urlFieldRadius,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: IconButton(
                    tooltip: l10n.pasteFromClipboard,
                    icon: const Icon(Icons.content_paste),
                    onPressed: _paste,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Search history dropdown (Phase 1).
              if (state.searchHistory.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.searchHistory,
                        prefixIcon: const Icon(Icons.history),
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppTokens.urlFieldRadius,
                          ),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: Text(l10n.searchHistoryHint),
                      items: state.searchHistory
                          .map(
                            (url) => DropdownMenuItem(
                              value: url,
                              child: Text(url, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          _urlController.text = value;
                          _isPlaylist = UrlValidation.looksLikePlaylist(value);
                          setState(() {});
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: () => ref
                            .read(downloadControllerProvider.notifier)
                            .clearSearchHistory(),
                        icon: const Icon(Icons.clear_all),
                        label: Text(l10n.clearHistory),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: state.inspecting || state.searching
                        ? null
                        : _inspect,
                    icon: state.inspecting || state.searching
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.onSurfaceVariant,
                            ),
                          )
                        : const Icon(Icons.search),
                    label: Text(
                      state.inspecting
                          ? l10n.checking
                          : state.searching
                          ? l10n.searching
                          : l10n.inspect,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: info == null ? null : () => _download(info),
                    icon: const Icon(Icons.download),
                    label: Text(l10n.download),
                  ),
                ],
              ),
              if (state.searching)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Semantics(
                    label: l10n.searching,
                    child: const LinearProgressIndicator(),
                  ),
                ),
            ],
          ),
        ),
        if (state.error != null) ...[
          const SizedBox(height: 16),
          _ErrorBanner(
            message: state.error!,
            onDismiss: () {
              ref.read(downloadControllerProvider.notifier).clearError();
            },
          ),
        ],
        if (state.results.isNotEmpty || state.failedSearches.isNotEmpty) ...[
          const SizedBox(height: 16),
          _ResultsPane(
            wide: wide,
            results: state.results,
            failed: state.failedSearches,
            hideThumbnails: settings.behavior.hideThumbnails,
            selectionMode: _selectionMode,
            selected: _selectedResults,
            onToggleSelectionMode: () => setState(() {
              _selectionMode = !_selectionMode;
              if (!_selectionMode) _selectedResults.clear();
            }),
            onSelect: (id, selected) => setState(() {
              if (selected) {
                _selectedResults.add(id);
              } else {
                _selectedResults.remove(id);
              }
            }),
            onSelectAll: () => setState(() {
              _selectedResults.addAll(state.results.map((r) => r.id));
            }),
            onInvert: () => setState(() {
              final all = state.results.map((r) => r.id).toSet();
              _selectedResults
                ..clear()
                ..addAll(all.difference(_selectedResults));
            }),
            onClear: () =>
                ref.read(downloadControllerProvider.notifier).clearResults(),
            onDownload: (video, audio, forceCard) => _download(
              video,
              urlOverride: video.webUrl,
              forceCard: forceCard,
              audio: audio,
            ),
            onDownloadSelected: () async {
              final selected = state.results
                  .where((r) => _selectedResults.contains(r.id))
                  .toList();
              if (selected.isEmpty) return;
              final settings = ref.read(settingsProvider);
              final config = DownloadConfig.fromSettings(settings);
              final format = FormatOption(
                id: 'bestvideo+bestaudio/best',
                label: l10n.formatBestQuality,
                extension: 'mp4',
                tier: 'best',
              );
              if (settings.behavior.showDownloadCard || _selectionMode) {
                final plan = await showDownloadCard(
                  context,
                  info: selected.first,
                  initial: config,
                  format: format,
                );
                if (plan == null || !mounted) return;
                await ref
                    .read(downloadControllerProvider.notifier)
                    .startFromResults(
                      selected,
                      format: plan.format,
                      config: plan.config,
                      saved: plan.save,
                    );
              } else {
                await ref
                    .read(downloadControllerProvider.notifier)
                    .startFromResults(selected, format: format, config: config);
              }
              if (mounted) {
                setState(() {
                  _selectionMode = false;
                  _selectedResults.clear();
                });
              }
            },
          ),
        ],
        // Recommendations feed: shown on the empty download screen.
        // "My design decision (not in M3)": instead of an external API, show
        // quick-start suggestions (recent links are already in the URL field
        // history dropdown). Cards enter with SpringIn.
        if (info == null &&
            playlist == null &&
            state.error == null &&
            state.results.isEmpty &&
            state.failedSearches.isEmpty) ...[
          const SizedBox(height: 24),
          _RecommendationsFeed(
            onQuickMode: () => context.go('/settings'),
            onPlaylist: () => setState(() => _isPlaylist = true),
          ),
        ],
        if (info != null) ...[
          const SizedBox(height: 24),
          SpringIn(child: _MetadataCard(info: info)),
          const SizedBox(height: 16),
          _QualityRow(
            format: _formatFor(info),
            onChanged: () => _changeFormat(info),
          ),
        ],
        if (playlist != null) ...[
          const SizedBox(height: 24),
          SpringIn(
            child: _PlaylistCard(
              playlist: playlist,
              format: _playlistSelection,
              onFormatChanged: (format) =>
                  setState(() => _playlistFormat = format),
              onQueue: () => _queuePlaylist(playlist),
            ),
          ),
        ],
      ],
    );
  }

  Widget _activityPane(List<DownloadTask> tasks) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = l10nOf(context);
    final controller = ref.read(downloadControllerProvider.notifier);
    final state = ref.watch(downloadControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              l10n.activity,
              style: AppType.titleMediumEmphasized.copyWith(
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(width: 8),
            if (tasks.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: scheme.tertiaryContainer,
                  borderRadius: AppTokens.radiusFull,
                ),
                child: Text(
                  '${tasks.length}',
                  style: AppType.labelMediumEmphasized.copyWith(
                    color: scheme.onTertiaryContainer,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (state.tasks.where((t) => t.saved).isNotEmpty) ...[
          Text(l10n.savedDownloads, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          ...state.tasks
              .where((t) => t.saved)
              .map(
                (task) => ListTile(
                  dense: true,
                  leading: Icon(Icons.bookmark, color: scheme.primary),
                  title: Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    task.url,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: FilledButton.tonal(
                    onPressed: () => controller.queueSaved(task.id),
                    child: Text(l10n.addToQueue(1)),
                  ),
                ),
              ),
          const SizedBox(height: 12),
        ],
        if (tasks.isEmpty)
          SpringIn(
            child: StateView.empty(
              title: l10n.noActiveDownloads,
              message: l10n.noActiveDownloadsHint,
              icon: Icons.download_done_outlined,
            ),
          )
        else
          ReorderableListView.builder(
            shrinkWrap: true,
            primary: false,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: tasks.length,
            onReorderItem: controller.reorder,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Padding(
                key: ValueKey(task.id),
                padding: const EdgeInsets.only(bottom: 12),
                child: ActiveDownloadCard(
                  task: task,
                  index: index,
                  onCancel: () => controller.cancel(task.id),
                  onPause: () => controller.pause(task.id),
                  onResume: () => controller.resume(task.id),
                  onRetry: () => controller.retry(task.id),
                  onMoveUp: index > 0
                      ? () => controller.reorder(index, index - 1)
                      : null,
                  onMoveDown: index < tasks.length - 1
                      ? () => controller.reorder(index, index + 1)
                      : null,
                  onSchedule: () => _showSchedulePicker(task),
                  onUnschedule: () => controller.unschedule(task.id),
                  onDelete: () => _deleteWithUndo(task, index),
                ),
              );
            },
          ),
        if (_recentCompleted.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(l10n.recentCompletions, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          ..._recentCompleted.map(
            (task) => ListTile(
              dense: true,
              leading: Icon(Icons.check_circle, color: scheme.primary),
              title: Text(
                task.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: task.filePath == null
                  ? null
                  : Text(
                      task.filePath!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
              trailing: task.filePath == null
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.open_in_new),
                      tooltip: l10n.open,
                      onPressed: () => LibraryActions.open(task),
                    ),
            ),
          ),
        ],
      ],
    );
  }

  List<DownloadTask> get _recentCompleted => ref
      .watch(downloadControllerProvider)
      .tasks
      .where((task) => task.status == DownloadStatus.completed && !task.saved)
      .take(5)
      .toList();
}

/// Empty-state recommendations feed.
/// From M3 (containment.md): surfaceContainerLow container, CornerLarge
/// top corners, cards enter with Springs.expressiveDefaultSpatial.
/// "My design decision (not in M3)": quick-start suggestions replace an
/// external NewPipe/YouTube API feed; recent links live in the URL history.
class _RecommendationsFeed extends StatelessWidget {
  const _RecommendationsFeed({
    required this.onQuickMode,
    required this.onPlaylist,
  });

  final VoidCallback onQuickMode;
  final VoidCallback onPlaylist;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final suggestions = <(String, String, IconData)>[
      (l10n.quickDownloadTooltip, l10n.recommendationQuickHint, Icons.flash_on),
      (l10n.playlist, l10n.recommendationPlaylistHint, Icons.playlist_play),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.recommendationsTitle,
            style: theme.titleSmall!.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: suggestions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final (label, hint, icon) = suggestions[index];
                final action = index == 0 ? onQuickMode : onPlaylist;
                // "My design decision (not in M3)": 40ms stagger per card.
                return SpringIn(
                  child: SizedBox(
                    width: 180,
                    child: Material(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                        onTap: action,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(icon, color: scheme.primary, size: 20),
                              const SizedBox(height: 4),
                              Text(
                                label,
                                style: theme.titleSmall!.copyWith(
                                  color: scheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Expanded(
                                child: Text(
                                  hint,
                                  style: theme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Multi-result list produced by links, search queries or imported .txt files.
class _ResultsPane extends StatelessWidget {
  const _ResultsPane({
    required this.results,
    required this.failed,
    required this.hideThumbnails,
    required this.selectionMode,
    required this.selected,
    required this.onToggleSelectionMode,
    required this.onSelect,
    required this.onSelectAll,
    required this.onInvert,
    required this.onClear,
    required this.onDownload,
    required this.onDownloadSelected,
    required this.wide,
  });

  final bool wide;
  final List<VideoInfo> results;
  final List<String> failed;
  final bool hideThumbnails;
  final bool selectionMode;
  final Set<String> selected;
  final VoidCallback onToggleSelectionMode;
  final void Function(String id, bool selected) onSelect;
  final VoidCallback onSelectAll;
  final VoidCallback onInvert;
  final VoidCallback onClear;
  final void Function(VideoInfo video, bool audio, bool forceCard) onDownload;
  final VoidCallback onDownloadSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    return Container(
      padding: const EdgeInsets.all(AppTokens.radiusLg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.search, color: scheme.primary),
              const SizedBox(width: 8),
              Text(
                l10n.resultsCount(results.length),
                style: AppType.titleMediumEmphasized.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: l10n.selectAllResults,
                icon: const Icon(Icons.select_all),
                onPressed: selectionMode ? onSelectAll : onToggleSelectionMode,
              ),
              IconButton(
                tooltip: l10n.clearResults,
                icon: const Icon(Icons.clear_all),
                onPressed: onClear,
              ),
            ],
          ),
          if (selectionMode) ...[
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: onSelectAll,
                  child: Text(l10n.selectAllResults),
                ),
                OutlinedButton(
                  onPressed: onInvert,
                  child: Text(l10n.invertSelection),
                ),
                FilledButton.icon(
                  onPressed: selected.isEmpty ? null : onDownloadSelected,
                  icon: const Icon(Icons.download),
                  label: Text(l10n.downloadSelected(selected.length)),
                ),
                TextButton(
                  onPressed: onToggleSelectionMode,
                  child: Text(l10n.cancel),
                ),
              ],
            ),
          ],
          if (failed.isNotEmpty) ...[
            const SizedBox(height: 8),
            Semantics(
              container: true,
              label: l10n.failedSearches(failed.join(', ')),
              child: ExcludeSemantics(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.errorContainer,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                  ),
                  child: Text(
                    l10n.failedSearches(failed.join(', ')),
                    style: theme.bodySmall?.copyWith(
                      color: scheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          (wide && results.length > 20)
              ? GridView.builder(
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 400,
                    mainAxisSpacing: AppTokens.radiusSm,
                    crossAxisSpacing: AppTokens.radiusSm,
                    mainAxisExtent: 88,
                  ),
                  itemCount: results.length,
                  itemBuilder: (context, index) =>
                      _resultTile(context, results[index]),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: results.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppTokens.radiusSm),
                  itemBuilder: (context, index) =>
                      _resultTile(context, results[index]),
                ),
        ],
      ),
    );
  }

  Widget _resultTile(BuildContext context, VideoInfo video) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final isSelected = selected.contains(video.id);
    return Material(
      color: isSelected
          ? scheme.secondaryContainer
          : scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        onTap: selectionMode ? () => onSelect(video.id, !isSelected) : null,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              if (selectionMode)
                Checkbox(
                  value: isSelected,
                  onChanged: (value) => onSelect(video.id, value ?? false),
                ),
              if (!hideThumbnails && video.thumbnailUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppTokens.thumbnailRadius,
                  ),
                  child: Image.network(
                    video.thumbnailUrl!,
                    width: 80,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 80,
                      height: 56,
                      color: scheme.primaryContainer,
                      child: Icon(
                        Icons.thumb_down_off_alt_outlined,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.titleSmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    Text(
                      [
                        video.channel ?? l10n.unknownChannel,
                        if (video.durationSeconds != null)
                          AppFormat.duration(video.durationSeconds!, l10n),
                      ].join(' · '),
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              // M3 (layout.md): 48dp minimum target.
              IconButton.filledTonal(
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: l10n.shareCardAudio,
                icon: const Icon(Icons.audiotrack),
                onPressed: () => onDownload(video, true, true),
              ),
              const SizedBox(width: 4),
              IconButton.filledTonal(
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: l10n.shareCardVideo,
                icon: const Icon(Icons.movie_outlined),
                onPressed: () => onDownload(video, false, true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QualityRow extends StatelessWidget {
  const _QualityRow({required this.format, required this.onChanged});

  final FormatOption format;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
      ),
      child: Row(
        children: [
          Icon(Icons.high_quality_outlined, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.quality, style: theme.bodySmall),
                Text(
                  l10n.qualityValue(format.label, format.extension),
                  style: AppType.titleMediumEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          TextButton(onPressed: onChanged, child: Text(l10n.change)),
        ],
      ),
    );
  }
}

class _PlaylistCard extends StatelessWidget {
  const _PlaylistCard({
    required this.playlist,
    required this.format,
    required this.onFormatChanged,
    required this.onQueue,
  });

  final PlaylistInfo playlist;
  final FormatOption format;
  final ValueChanged<FormatOption> onFormatChanged;
  final VoidCallback onQueue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    return Container(
      padding: const EdgeInsets.all(AppTokens.radiusLg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.urlContainerRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.playlist_play, color: scheme.primary, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      playlist.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppType.titleMediumEmphasized.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    Text(
                      l10n.videosCount(playlist.entries.length),
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(l10n.qualityForAllVideos, style: theme.titleSmall),
          const SizedBox(height: 8),
          ConnectedButtonGroup<FormatOption>(
            options: [
              for (final option in _playlistFormats(l10n))
                (option, option.label),
            ],
            selected: format,
            onChanged: onFormatChanged,
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: playlist.entries.isEmpty ? null : onQueue,
            icon: const Icon(Icons.playlist_add),
            label: Text(l10n.selectVideos(playlist.entries.length)),
          ),
        ],
      ),
    );
  }
}

class _MetadataCard extends StatelessWidget {
  const _MetadataCard({required this.info});

  final VideoInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = l10nOf(context);
    final duration = info.durationSeconds;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.radiusLg),
        child: Row(
          children: [
            VideoThumbnail(
              url: info.thumbnailUrl,
              size: AppTokens.thumbnailSizeLarge,
              icon: Icons.play_circle_fill_rounded,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    info.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppType.titleMediumEmphasized.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      info.channel ?? l10n.unknownChannel,
                      if (duration != null) AppFormat.duration(duration, l10n),
                    ].join(' · '),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Alert semantics announce the failure once; the dismiss button keeps its
    // own label so the error remains recoverable by screen-reader users.
    return Semantics(
      container: true,
      liveRegion: true,
      label: message,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: scheme.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: ExcludeSemantics(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: scheme.onErrorContainer),
                ),
              ),
            ),
            IconButton(
              tooltip: l10nOf(context).dismiss,
              icon: Icon(Icons.close, color: scheme.onErrorContainer),
              onPressed: onDismiss,
            ),
          ],
        ),
      ),
    );
  }
}
