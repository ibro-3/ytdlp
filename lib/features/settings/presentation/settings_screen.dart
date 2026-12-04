import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/fdroid.dart';
import '../../../core/l10n.dart';
import '../../../core/platform.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/confirm.dart';
import '../../../shared/connected_button_group.dart';
import '../../download/data/binary_resolver.dart';
import '../../download/application/download_controller.dart';
import '../../download/application/observe_sources_controller.dart';
import 'update_manager.dart';
import '../data/backup_service.dart';
import '../application/settings_controller.dart';
import '../data/app_settings.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _binaryController = TextEditingController();
  final _ffmpegController = TextEditingController();
  final _aria2cController = TextEditingController();
  final _outputController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final settings = ref.read(settingsProvider);
    _binaryController.text = settings.ytDlpPath;
    _ffmpegController.text = settings.ffmpegPath;
    _aria2cController.text = settings.aria2cPath;
    _outputController.text = settings.outputDirectory;
  }

  @override
  void dispose() {
    _binaryController.dispose();
    _ffmpegController.dispose();
    _aria2cController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  /// Serializes a full backup to the clipboard so it can be moved between
  /// devices without an OS file picker.
  Future<void> _exportBackupToClipboard() async {
    final l10n = l10nOf(context);
    final file = await ref
        .read(_backupServiceProvider)
        .createBackup(
          settings: ref.read(settingsProvider),
          tasks: ref.read(downloadControllerProvider).tasks,
          sources: ref.read(observeSourcesProvider),
          searchHistory: ref.read(downloadControllerProvider).searchHistory,
        );
    await Clipboard.setData(ClipboardData(text: await file.readAsString()));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.backupCopied)));
  }

  /// Reads a backup JSON from the clipboard and applies it like a file restore.
  Future<void> _importBackupFromClipboard() async {
    final l10n = l10nOf(context);
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    try {
      final service = ref.read(_backupServiceProvider);
      final temp = await service.importText(text);
      final payload = await service.readBackup(temp);
      await ref.read(settingsProvider.notifier).update((_) => payload.settings);
      await ref
          .read(downloadControllerProvider.notifier)
          .restoreAll(payload.tasks);
      await ref
          .read(downloadControllerProvider.notifier)
          .restoreSearchHistory(payload.searchHistory);
      await ref
          .read(observeSourcesProvider.notifier)
          .restoreAll(payload.sources);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.restoreSuccess)));
      }
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.backupImportInvalid)));
      }
    }
  }

  Future<void> _checkBinaries() async {
    final l10n = l10nOf(context);
    final settings = ref.read(settingsProvider);
    final ytdlp = await ref
        .read(snarfServiceProvider)
        .resolveBinary(settings.ytDlpPath);
    final results = <String>[
      ytdlp == null
          ? l10n.toolMissing('yt-dlp')
          : l10n.toolAvailable('yt-dlp', ytdlp),
    ];
    for (final tool in ['ffmpeg', 'aria2c']) {
      final path = await resolveTool(
        name: tool,
        configuredPath: tool == 'ffmpeg'
            ? settings.ffmpegPath
            : settings.aria2cPath,
        siblingOf: ytdlp,
      );
      results.add(
        path == null ? l10n.toolMissing(tool) : l10n.toolAvailable(tool, path),
      );
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(results.join('\n'))));
  }

  Future<void> _updateBinary() async {
    final settings = ref.read(settingsProvider);
    final path = await ref
        .read(snarfServiceProvider)
        .resolveBinary(settings.ytDlpPath);
    if (path == null) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10nOf(context).ytDlpNotFound)));
      }
      return;
    }
    final result = await ref.read(snarfServiceProvider).updateBinary(path);
    if (!mounted) return;
    final l10n = l10nOf(context);
    final message = result.exitCode == 0
        ? l10n.ytDlpUpToDate
        : l10n.updateFailed((result.stderr as String).trim());
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    ref.listen(settingsProvider, (previous, next) {
      if (previous?.ytDlpPath != next.ytDlpPath) {
        _binaryController.text = next.ytDlpPath;
      }
      if (previous?.ffmpegPath != next.ffmpegPath) {
        _ffmpegController.text = next.ffmpegPath;
      }
      if (previous?.aria2cPath != next.aria2cPath) {
        _aria2cController.text = next.aria2cPath;
      }
      if (previous?.outputDirectory != next.outputDirectory) {
        _outputController.text = next.outputDirectory;
      }
    });
    final theme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBar(
          automaticallyImplyLeading: false,
          title: Text(l10n.settings),
          backgroundColor: scheme.surface,
          surfaceTintColor: Colors.transparent,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // M3 (layout.md): two panes at medium are only for low-density
              // content. This screen has dense text fields and button groups,
              // so "my design decision (not in M3)" is to keep one pane until
              // the expanded breakpoint.
              final twoColumns =
                  constraints.maxWidth >= AppTokens.wideBreakpoint;
              final margin = twoColumns
                  ? AppTokens.wideMargin
                  : AppTokens.compactMargin;
              List<Widget> stack(List<Widget> sections) {
                final result = <Widget>[];
                for (var i = 0; i < sections.length; i++) {
                  if (i > 0) result.add(const SizedBox(height: 24));
                  result.add(sections[i]);
                }
                return result;
              }

              final sections = <Widget>[
                _Section(
                  title: l10n.engine,
                  children: [
                    if (AppPlatform.isAndroid)
                      Text(
                        l10n.androidEngineNote,
                        style: theme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      )
                    else ...[
                      TextField(
                        controller: _binaryController,
                        decoration: InputDecoration(
                          labelText: l10n.ytDlpPath,
                          hintText: l10n.autoDetect,
                          prefixIcon: Icon(Icons.terminal),
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) => ref
                            .read(settingsProvider.notifier)
                            .setYtDlpPath(value),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _ffmpegController,
                        decoration: InputDecoration(
                          labelText: l10n.ffmpegPath,
                          hintText: l10n.autoDetect,
                          prefixIcon: Icon(Icons.movie_creation_outlined),
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) => ref
                            .read(settingsProvider.notifier)
                            .setFfmpegPath(value),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _aria2cController,
                        decoration: InputDecoration(
                          labelText: l10n.aria2cPath,
                          hintText: l10n.autoDetect,
                          prefixIcon: Icon(Icons.rocket_launch_outlined),
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) => ref
                            .read(settingsProvider.notifier)
                            .setAria2cPath(value),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          FilledButton.icon(
                            onPressed: _checkBinaries,
                            icon: const Icon(Icons.check_circle_outline),
                            label: Text(l10n.check),
                          ),
                          const SizedBox(width: 8),
                          TextButton.icon(
                            onPressed: _updateBinary,
                            icon: const Icon(Icons.system_update_alt),
                            label: Text(l10n.updateYtDlp),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.useAria2c),
                        subtitle: Text(l10n.useAria2cSubtitle),
                        value: settings.useAria2c,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .setUseAria2c(value),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (!kFdroid)
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => showUpdateManager(context, settings),
                          icon: const Icon(Icons.system_update_alt),
                          label: Text(l10n.manageUpdates),
                        ),
                      ),
                    const SizedBox(height: 12),
                    _CommandTemplatesSection(),
                    const SizedBox(height: 12),
                    _PoTokenSection(),
                  ],
                ),
                _Section(
                  title: l10n.downloadsSettings,
                  children: [
                    TextField(
                      controller: _outputController,
                      decoration: InputDecoration(
                        labelText: l10n.outputFolder,
                        prefixIcon: Icon(Icons.folder_outlined),
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (value) => ref
                          .read(settingsProvider.notifier)
                          .setOutputDirectory(value),
                    ),
                    const SizedBox(height: 12),
                    _FilenameTemplateField(),
                    const SizedBox(height: 8),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.quickDownloadMode),
                        subtitle: Text(l10n.quickDownloadModeSubtitle),
                        value: settings.quickDownloadMode,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .update(
                              (s) => s.copyWith(quickDownloadMode: value),
                            ),
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.allOptions,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/settings/options'),
                        icon: const Icon(Icons.tune),
                        label: Text(l10n.allOptions),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/cookies'),
                        icon: const Icon(Icons.cookie_outlined),
                        label: Text(l10n.cookiesTitle),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/observe-sources'),
                        icon: const Icon(Icons.auto_mode),
                        label: Text(l10n.sourcesTitle),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/logs'),
                        icon: const Icon(Icons.article_outlined),
                        label: Text(l10n.logsTitle),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/terminal'),
                        icon: const Icon(Icons.terminal),
                        label: Text(l10n.terminalTitle),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/files-manager'),
                        icon: const Icon(Icons.folder_open),
                        label: Text(l10n.filesManager),
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.queueSettings,
                  children: [
                    Text(l10n.concurrentDownloads, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<int>(
                      options: const [(1, '1'), (2, '2'), (3, '3')],
                      selected: settings.maxConcurrent.clamp(1, 3),
                      onChanged: (value) => ref
                          .read(settingsProvider.notifier)
                          .update(
                            (settings) =>
                                settings.copyWith(maxConcurrent: value),
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.automaticRetries, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<int>(
                      options: [
                        (0, l10n.retriesOff),
                        (1, '1'),
                        (2, '2'),
                        (3, '3'),
                      ],
                      selected: settings.maxRetries,
                      onChanged: (value) => ref
                          .read(settingsProvider.notifier)
                          .update(
                            (settings) => settings.copyWith(maxRetries: value),
                          ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.retryOnFailure),
                        value: settings.autoRetry,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .update(
                              (settings) => settings.copyWith(autoRetry: value),
                            ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.completionNotifications),
                        value: settings.notifications,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .update(
                              (settings) =>
                                  settings.copyWith(notifications: value),
                            ),
                      ),
                    ),
                  ],
                ),
                _Section(
                  title: l10n.appearance,
                  children: [
                    Text(l10n.theme, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<String>(
                      options: [
                        ('system', l10n.system),
                        ('light', l10n.light),
                        ('dark', l10n.dark),
                      ],
                      selected: settings.themeMode,
                      onChanged: (value) => ref
                          .read(settingsProvider.notifier)
                          .setThemeMode(value),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.language, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<String>(
                      options: [
                        ('system', l10n.system),
                        ('en', 'English'),
                        ('es', 'Español'),
                      ],
                      selected: settings.locale,
                      onChanged: (value) =>
                          ref.read(settingsProvider.notifier).setLocale(value),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.dynamicColor),
                        subtitle: Text(l10n.dynamicColorSubtitle),
                        value: settings.dynamicColor,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .setDynamicColor(value),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(l10n.contrastLevel, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<String>(
                      options: [
                        ('standard', l10n.contrastStandard),
                        ('medium', l10n.contrastMedium),
                        ('high', l10n.contrastHigh),
                      ],
                      selected: settings.contrastLevel,
                      onChanged: (value) => ref
                          .read(settingsProvider.notifier)
                          .setContrastLevel(value),
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.railModeSetting, style: theme.titleSmall),
                    const SizedBox(height: 12),
                    ConnectedButtonGroup<String>(
                      options: [
                        ('auto', l10n.railModeAuto),
                        ('collapsed', l10n.railModeCollapsed),
                        ('expanded', l10n.railModeExpanded),
                      ],
                      selected: settings.railMode,
                      onChanged: (value) => ref
                          .read(settingsProvider.notifier)
                          .setRailMode(value),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.sideSheetPickerSetting),
                        value: settings.sideSheetFormatPicker,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .setSideSheetFormatPicker(value),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: settings.supportingPaneWidth == null
                            ? null
                            : () => ref
                                  .read(settingsProvider.notifier)
                                  .setSupportingPaneWidth(null),
                        icon: const Icon(Icons.format_clear),
                        label: Text(l10n.resetPaneWidth),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.incognitoMode),
                        subtitle: Text(l10n.incognitoModeSubtitle),
                        secondary: Icon(
                          settings.incognitoMode
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        value: settings.incognitoMode,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .update((s) => s.copyWith(incognitoMode: value)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const _NavOrderEditor(),
                  ],
                ),
                _Section(
                  title: l10n.backupRestore,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              final file = await ref
                                  .read(_backupServiceProvider)
                                  .createBackup(
                                    settings: ref.read(settingsProvider),
                                    tasks: ref
                                        .read(downloadControllerProvider)
                                        .tasks,
                                    sources: ref.read(observeSourcesProvider),
                                    searchHistory: ref
                                        .read(downloadControllerProvider)
                                        .searchHistory,
                                  );
                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text(l10n.backupCreated(file.path)),
                                ),
                              );
                            },
                            icon: const Icon(Icons.backup_outlined),
                            label: Text(l10n.createBackup),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => showDialog(
                              context: context,
                              builder: (context) => const _RestoreDialog(),
                            ),
                            icon: const Icon(Icons.restore),
                            label: Text(l10n.restoreBackup),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _exportBackupToClipboard,
                            icon: const Icon(Icons.copy_all_outlined),
                            label: Text(l10n.exportBackupClipboard),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _importBackupFromClipboard,
                            icon: const Icon(Icons.content_paste),
                            label: Text(l10n.importBackupClipboard),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Material(
                      color: Colors.transparent,
                      child: SwitchListTile(
                        title: Text(l10n.autoBackup),
                        subtitle: Text(l10n.autoBackupSubtitle),
                        value: settings.autoBackup,
                        onChanged: (value) => ref
                            .read(settingsProvider.notifier)
                            .update((s) => s.copyWith(autoBackup: value)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/files-manager'),
                        icon: const Icon(Icons.folder_open),
                        label: Text(l10n.filesManager),
                      ),
                    ),
                  ],
                ),
              ];
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: margin, vertical: 16),
                child: twoColumns
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: stack(sections.take(2).toList()),
                            ),
                          ),
                          const SizedBox(width: AppTokens.paneSpacer),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: stack(sections.skip(2).toList()),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: stack(sections),
                      ),
              );
            },
          ),
        ),
      ],
    );
  }
}

final _backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(),
);

/// Restore dialog: lists available backups, confirms an overwrite, then
/// applies the payload to settings and the download queue.
/// "My design decision (not in M3)": restores are read from the app support
/// directory so no OS file picker is required on either platform.
class _RestoreDialog extends ConsumerStatefulWidget {
  const _RestoreDialog();

  @override
  ConsumerState<_RestoreDialog> createState() => _RestoreDialogState();
}

class _RestoreDialogState extends ConsumerState<_RestoreDialog> {
  late final Future<List<File>> _backupsFuture = ref
      .read(_backupServiceProvider)
      .listBackups();

  Future<void> _restore(File file) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = l10nOf(context);
    try {
      final payload = await ref.read(_backupServiceProvider).readBackup(file);
      await ref.read(settingsProvider.notifier).update((_) => payload.settings);
      await ref
          .read(downloadControllerProvider.notifier)
          .restoreAll(payload.tasks);
      await ref
          .read(downloadControllerProvider.notifier)
          .restoreSearchHistory(payload.searchHistory);
      await ref
          .read(observeSourcesProvider.notifier)
          .restoreAll(payload.sources);
      if (mounted) {
        Navigator.of(context).pop();
        messenger.showSnackBar(SnackBar(content: Text(l10n.restoreSuccess)));
      }
    } on Object catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.restoreFailed('$error'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);

    return AlertDialog(
      title: Text(l10n.restoreBackup),
      content: SizedBox(
        width: double.maxFinite,
        child: FutureBuilder<List<File>>(
          future: _backupsFuture,
          builder: (context, snapshot) {
            final files = snapshot.data;
            if (files == null) {
              return const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (files.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  l10n.noBackups,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              );
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.restoreBackupBody),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: files.length,
                    separatorBuilder: (_, _) =>
                        Divider(color: scheme.outlineVariant, height: 1),
                    itemBuilder: (context, index) {
                      final file = files[index];
                      return ListTile(
                        leading: Icon(
                          Icons.backup_outlined,
                          color: scheme.primary,
                        ),
                        title: Text(
                          file.uri.pathSegments.last,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          file.lastModifiedSync().toLocal().toString(),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        onTap: () => _restore(file),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

/// Navigation order editor with drag-to-reorder and visibility toggles.
/// "My design decision (not in M3)": hiding a destination removes it from
/// the persisted order list rather than storing a separate flag.
class _NavOrderEditor extends ConsumerWidget {
  const _NavOrderEditor();

  static const _destinations = [
    ('download', Icons.download_outlined),
    ('library', Icons.video_library_outlined),
    ('settings', Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final l10n = l10nOf(context);
    final order = settings.navOrder.isEmpty
        ? _destinations.map((d) => d.$1).toList()
        : [...settings.navOrder];
    for (final dest in _destinations) {
      if (!order.contains(dest.$1)) order.add(dest.$1);
    }

    String labelFor(String key) => switch (key) {
      'download' => l10n.download,
      'library' => l10n.library,
      _ => l10n.settings,
    };
    IconData iconFor(String key) => _destinations
        .firstWhere(
          (d) => d.$1 == key,
          orElse: () => ('settings', Icons.settings_outlined),
        )
        .$2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.navOrder, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 4),
        Text(
          l10n.navOrderSubtitle,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: order.length,
          onReorderItem: (oldIndex, newIndex) {
            final updated = [...order];
            final item = updated.removeAt(oldIndex);
            updated.insert(newIndex, item);
            ref
                .read(settingsProvider.notifier)
                .update((s) => s.copyWith(navOrder: updated));
          },
          itemBuilder: (context, index) {
            final key = order[index];
            final visible =
                settings.navOrder.isEmpty || settings.navOrder.contains(key);
            return ListTile(
              key: ValueKey(key),
              leading: Icon(iconFor(key)),
              title: Text(labelFor(key)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    value: visible,
                    onChanged: (value) {
                      final updated = [...order];
                      if (value) {
                        if (!updated.contains(key)) updated.add(key);
                      } else {
                        updated.remove(key);
                      }
                      ref
                          .read(settingsProvider.notifier)
                          .update((s) => s.copyWith(navOrder: updated));
                    },
                  ),
                  const Icon(Icons.drag_handle, size: 20),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Filename template field with live preview card.
class _FilenameTemplateField extends ConsumerWidget {
  const _FilenameTemplateField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final controller = TextEditingController(text: settings.filenameTemplate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: l10n.filenameTemplate,
            hintText: l10n.filenameTemplateHint,
            prefixIcon: const Icon(Icons.text_fields),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
          ),
          onSubmitted: (value) => ref
              .read(settingsProvider.notifier)
              .update((s) => s.copyWith(filenameTemplate: value)),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          ),
          child: Row(
            children: [
              const Icon(Icons.description_outlined, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  controller.text.isNotEmpty
                      ? controller.text
                      : l10n.filenameTemplateHint,
                  style: theme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Command templates section in Engine settings.
/// "My design decision (not in M3)": this lives as a sub-panel in Engine.
class _CommandTemplatesSection extends ConsumerWidget {
  const _CommandTemplatesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final templates = settings.commandTemplates;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(l10n.commandTemplates, style: theme.titleSmall),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.copy_all_outlined),
              tooltip: l10n.exportTemplates,
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(
                    text: jsonEncode(templates.map((t) => t.toJson()).toList()),
                  ),
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.templatesExported)),
                  );
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.download_outlined),
              tooltip: l10n.importTemplates,
              onPressed: () async {
                final data = await Clipboard.getData(Clipboard.kTextPlain);
                if (!context.mounted) return;
                try {
                  final decoded = jsonDecode(data?.text ?? '');
                  if (decoded is! List) throw const FormatException();
                  final incoming = decoded
                      .whereType<Map<String, Object?>>()
                      .map(CommandTemplate.fromJson)
                      .toList();
                  if (incoming.isEmpty) throw const FormatException();
                  final merged = [...templates];
                  for (final template in incoming) {
                    final index = merged.indexWhere((t) => t.id == template.id);
                    if (index >= 0) {
                      merged[index] = template;
                    } else {
                      merged.add(template);
                    }
                  }
                  await ref
                      .read(settingsProvider.notifier)
                      .update((s) => s.copyWith(commandTemplates: merged));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.templatesImported)),
                    );
                  }
                } on Object {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.templatesImportInvalid)),
                    );
                  }
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: l10n.newTemplate,
              onPressed: () => _showTemplateEditor(context, ref),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.commandTemplatesSubtitle,
          style: theme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        if (templates.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
            child: Text(
              l10n.noTemplates,
              style: theme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: templates.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final template = templates[index];
              return ListTile(
                key: ValueKey(template.id),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                ),
                tileColor: scheme.surfaceContainerHigh,
                leading: CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  foregroundColor: scheme.onPrimaryContainer,
                  child: Text(
                    template.label.isNotEmpty ? template.label[0] : '?',
                  ),
                ),
                title: Text(template.label, style: theme.titleMedium),
                subtitle: Text(
                  template.args,
                  style: theme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontFamily: 'monospace',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.editTemplate,
                      onPressed: () =>
                          _showTemplateEditor(context, ref, template: template),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.deleteTemplate,
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: l10n.deleteTemplate,
                          message: l10n.confirmDelete,
                          confirmLabel: l10n.delete,
                          cancelLabel: l10n.cancel,
                          destructive: true,
                        );
                        if (confirmed) _deleteTemplate(ref, template.id);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  void _showTemplateEditor(
    BuildContext context,
    WidgetRef ref, {
    CommandTemplate? template,
  }) {
    final l10n = l10nOf(context);
    final isEditing = template != null;
    final labelController = TextEditingController(text: template?.label ?? '');
    final argsController = TextEditingController(text: template?.args ?? '');
    final scheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTokens.bottomSheetRadius),
        ),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: AppTokens.sheetMaxWidth,
            maxHeight: MediaQuery.sizeOf(context).height * 0.8,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  isEditing ? l10n.editTemplate : l10n.newTemplate,
                  style: AppType.titleLargeEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: labelController,
                  decoration: InputDecoration(
                    labelText: l10n.templateLabel,
                    prefixIcon: const Icon(Icons.label_outline),
                    border: OutlineInputBorder(
                      borderRadius: AppTokens.radiusFull,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: argsController,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: l10n.templateArgs,
                    hintText: l10n.templateArgsHint,
                    prefixIcon: const Icon(Icons.terminal),
                    filled: true,
                    fillColor: scheme.surfaceContainerHighest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      borderSide: BorderSide.none,
                    ),
                    alignLabelWithHint: true,
                  ),
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 14,
                    height: 20 / 14,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.cancel),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        final label = labelController.text.trim();
                        final args = argsController.text.trim();
                        if (label.isEmpty) return;
                        final now = DateTime.now().millisecondsSinceEpoch;
                        final settings = ref.read(settingsProvider);
                        final updatedTemplates = [...settings.commandTemplates];
                        if (isEditing) {
                          final idx = updatedTemplates.indexWhere(
                            (t) => t.id == template.id,
                          );
                          if (idx >= 0) {
                            updatedTemplates[idx] = updatedTemplates[idx]
                                .copyWith(
                                  label: label,
                                  args: args,
                                  updatedAt: now,
                                );
                          }
                        } else {
                          updatedTemplates.add(
                            CommandTemplate(
                              id: now.toString(),
                              label: label,
                              args: args,
                              createdAt: now,
                              updatedAt: now,
                            ),
                          );
                        }
                        ref
                            .read(settingsProvider.notifier)
                            .update(
                              (s) => s.copyWith(
                                commandTemplates: updatedTemplates,
                              ),
                            );
                        Navigator.of(context).pop();
                      },
                      child: Text(l10n.save),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _deleteTemplate(WidgetRef ref, String templateId) {
    final settings = ref.read(settingsProvider);
    final updated = settings.commandTemplates
        .where((t) => t.id != templateId)
        .toList();
    ref
        .read(settingsProvider.notifier)
        .update((s) => s.copyWith(commandTemplates: updated));
  }
}

/// PO token provider toggle with status chip.
/// "My design decision (not in M3)": a local server port is assigned when the
/// toggle is enabled; yt-dlp receives `--extractor-args` for YouTube.
class _PoTokenSection extends ConsumerWidget {
  const _PoTokenSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final enabled = settings.poTokenEnabled;
    final port = settings.poTokenPort > 0 ? settings.poTokenPort : 8077;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: Colors.transparent,
          child: SwitchListTile(
            secondary: Icon(
              Icons.key,
              color: enabled ? scheme.primary : scheme.onSurfaceVariant,
            ),
            title: Text(l10n.poTokenProvider),
            subtitle: Text(l10n.poTokenProviderSubtitle),
            value: enabled,
            onChanged: (value) {
              ref
                  .read(settingsProvider.notifier)
                  .update(
                    (s) => s.copyWith(
                      poTokenEnabled: value,
                      poTokenPort: value
                          ? (s.poTokenPort > 0 ? s.poTokenPort : 8077)
                          : 0,
                    ),
                  );
            },
          ),
        ),
        if (enabled) ...[
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              avatar: Icon(
                Icons.check_circle,
                size: 16,
                color: scheme.onTertiaryContainer,
              ),
              label: Text(
                l10n.poTokenActive(port),
                style: theme.bodySmall?.copyWith(
                  color: scheme.onTertiaryContainer,
                ),
              ),
              backgroundColor: scheme.tertiaryContainer,
            ),
          ),
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppTokens.radiusLg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: AppType.titleMediumEmphasized.copyWith(
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}
