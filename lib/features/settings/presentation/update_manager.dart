import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/fdroid.dart';
import '../../../core/l10n.dart';
import '../../../core/platform.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../download/data/binary_resolver.dart';
import '../application/settings_controller.dart';
import '../data/app_settings.dart';
import '../data/update_service.dart';
import '../../../l10n/app_localizations.dart';

/// Opens the bundled-component update manager as a modal bottom sheet.
///
/// From M3 (components/containment.md): modal bottom sheet, 28dp top corners,
/// `surface container low`, scrim, max-width 640dp, initial height capped at
/// 50% of the window. **My design decision (not in M3):** ffmpeg and aria2c
/// are relocatable static binaries, so they can be rechecked but not updated
/// in place; only yt-dlp has a self-update command.
Future<void> showUpdateManager(BuildContext context, AppSettings settings) {
  if (kFdroid) return Future.value();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppTokens.bottomSheetRadius),
      ),
    ),
    constraints: const BoxConstraints(maxWidth: AppTokens.sheetMaxWidth),
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight:
            MediaQuery.sizeOf(context).height *
            AppTokens.modalSheetInitialHeightFactor,
      ),
      child: UpdateManagerSheet(settings: settings),
    ),
  );
}

class _Component {
  const _Component(this.name, this.icon, this.tool);

  final String name;
  final IconData icon;
  final String tool;
}

class _Status {
  const _Status({this.version, this.busy = false});

  final String? version;
  final bool busy;
}

class UpdateManagerSheet extends ConsumerStatefulWidget {
  const UpdateManagerSheet({super.key, required this.settings});

  final AppSettings settings;

  @override
  ConsumerState<UpdateManagerSheet> createState() => _UpdateManagerSheetState();
}

class _UpdateManagerSheetState extends ConsumerState<UpdateManagerSheet> {
  static const _engineChannel = MethodChannel('com.ibro3.snarf/engine');
  static const _components = [
    _Component('yt-dlp', Icons.terminal, 'yt-dlp'),
    _Component('ffmpeg', Icons.movie_creation_outlined, 'ffmpeg'),
    _Component('aria2c', Icons.rocket_launch_outlined, 'aria2c'),
  ];
  // "My design decision (not in M3)": Packages tab lists optional runtimes
  // that ytdlnis supports; availability is detected locally.
  static const _packages = [
    _Component('Python', Icons.code, 'python3'),
    _Component('NodeJS', Icons.code, 'node'),
    _Component('Deno', Icons.code, 'deno'),
  ];

  final _status = <String, _Status>{};
  final _packageStatus = <String, String>{};
  final _releases = <String, ReleaseInfo?>{};
  bool _loaded = false;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    for (final component in _components) {
      _status[component.tool] = const _Status();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    for (final component in _components) {
      _loadVersion(component);
    }
    for (final package in _packages) {
      _loadPackageVersion(package);
    }
    unawaited(_checkReleases());
  }

  /// Queries GitHub for the newest release of each component on the selected
  /// channel. Failures are silent: the sheet simply keeps showing versions.
  Future<void> _checkReleases() async {
    if (_checking) return;
    _checking = true;
    final settings = ref.read(settingsProvider);
    final releases = await ref.read(updateServiceProvider).checkAll(settings);
    if (!mounted) return;
    final l10n = l10nOf(context);
    setState(() {
      _releases
        ..clear()
        ..addAll(releases);
      _checking = false;
    });
    if (releases.values.every((release) => release == null)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.updateCheckFailed)));
    }
  }

  Future<void> _loadVersion(_Component component) async {
    final version = await _version(component);
    if (!mounted) return;
    setState(() => _status[component.tool] = _Status(version: version));
  }

  String _configuredPath(String tool) => switch (tool) {
    'yt-dlp' => widget.settings.ytDlpPath,
    'ffmpeg' => widget.settings.ffmpegPath,
    _ => widget.settings.aria2cPath,
  };

  Future<String?> _resolve(String tool) => resolveTool(
    name: tool,
    configuredPath: _configuredPath(tool),
    siblingOf: AppPlatform.isAndroid ? null : Platform.resolvedExecutable,
  );

  Future<String> _version(_Component component) async {
    final l10n = l10nOf(context);
    if (AppPlatform.isAndroid) {
      if (component.tool != 'yt-dlp') return l10n.bundledWithApp;
      try {
        final version = await _engineChannel.invokeMethod<String>('version');
        return version == null || version.isEmpty
            ? l10n.bundledWithApp
            : l10n.componentVersion(version);
      } on Object {
        return l10n.bundledWithApp;
      }
    }
    final path = await _resolve(component.tool);
    if (path == null) return l10n.toolMissing(component.name);
    try {
      final args = component.tool == 'ffmpeg' ? ['-version'] : ['--version'];
      final result = await Process.run(path, args);
      if (result.exitCode != 0) return l10n.toolMissing(component.name);
      final firstLine = (result.stdout as String).trim().split('\n').first;
      final version = component.tool == 'yt-dlp'
          ? firstLine
          : firstLine
                .replaceFirst(RegExp(r'^\w+ version\s*'), '')
                .split(' ')
                .first;
      return l10n.componentVersion(version);
    } on Object {
      return l10n.toolMissing(component.name);
    }
  }

  Future<String> _packageVersion(String tool) async {
    final l10n = l10nOf(context);
    if (AppPlatform.isAndroid) return l10n.notAvailableOnAndroid;
    try {
      final result = await Process.run(tool, ['--version']);
      if (result.exitCode != 0) return l10n.notInstalled;
      return (result.stdout as String).trim().split('\n').first;
    } on Object {
      return l10n.notInstalled;
    }
  }

  Future<void> _loadPackageVersion(_Component package) async {
    final version = await _packageVersion(package.tool);
    if (!mounted) return;
    setState(() => _packageStatus[package.tool] = version);
  }

  Future<void> _refresh(_Component component) async {
    if (!mounted) return;
    setState(() => _status[component.tool] = const _Status(busy: true));
    final version = await _version(component);
    if (!mounted) return;
    setState(() => _status[component.tool] = _Status(version: version));
  }

  Future<void> _act(_Component component) async {
    final l10n = l10nOf(context);
    if (component.tool == 'yt-dlp') {
      await _loadVersion(component); // recheck before updating
      if (!mounted) return;
      setState(() => _status[component.tool] = const _Status(busy: true));
      try {
        final settings = ref.read(settingsProvider);
        final channel = settings.updating.updateChannel;
        final custom = settings.updating.customChannels
            .where((c) => c.name == channel)
            .firstOrNull;
        if (custom != null && AppPlatform.isAndroid) {
          throw StateError(l10n.packageUpdateExternal);
        }
        final path = custom == null ? null : await _resolve(component.tool);
        if (custom != null && path == null) {
          throw StateError(l10n.ytDlpNotFound);
        }
        if (AppPlatform.isAndroid) {
          await _engineChannel.invokeMethod<void>('update', {
            'channel': channel,
          });
        } else if (custom != null) {
          final release = _releases[component.tool];
          if (release == null) throw StateError(l10n.updateFailed(channel));
          await ref
              .read(updateServiceProvider)
              .installAsset(
                release: release,
                tool: component.tool,
                destination: path!,
              );
        } else {
          final defaultPath = await _resolve(component.tool);
          if (defaultPath == null) throw StateError(l10n.ytDlpNotFound);
          await ref
              .read(updateServiceProvider)
              .updateYtDlp(defaultPath, channel);
        }
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.ytDlpUpToDate)));
        }
      } on Object catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.updateFailed('$error'))));
        }
      }
    }
    await _refresh(component);
    return;
  }

  /// Replaces a static helper binary with the newest release asset (desktop).
  Future<void> _installComponent(_Component component) async {
    final l10n = l10nOf(context);
    final release = _releases[component.tool];
    if (release == null) return;
    setState(() => _status[component.tool] = const _Status(busy: true));
    try {
      if (AppPlatform.isAndroid) {
        throw StateError(l10n.packageUpdateExternal);
      }
      final destination = await _resolve(component.tool);
      if (destination == null) {
        throw StateError(l10n.toolMissing(component.name));
      }
      await ref
          .read(updateServiceProvider)
          .installAsset(
            release: release,
            tool: component.tool,
            destination: destination,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.updateAvailable(release.tag))),
        );
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.updateFailed('$error'))));
      }
    }
    await _refresh(component);
  }

  Widget _coreItem(
    _Component component,
    ColorScheme scheme,
    TextTheme theme,
    AppLocalizations l10n,
  ) {
    final status = _status[component.tool] ?? const _Status();
    final release = _releases[component.tool];
    final canUpdate = component.tool == 'yt-dlp';
    final canInstall = !canUpdate && release != null && !AppPlatform.isAndroid;
    return SizedBox(
      height: AppTokens.listItemHeight,
      child: Material(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                ),
                child: Icon(component.icon, color: scheme.onPrimaryContainer),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      component.name,
                      style: AppType.labelLargeEmphasized.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        status.version ?? '',
                        if (release != null) l10n.updateAvailable(release.tag),
                      ].join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (status.busy)
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: AppTokens.progressThickness,
                  ),
                )
              else if (canUpdate || canInstall)
                IconButton.filledTonal(
                  tooltip: l10n.updateComponent,
                  icon: const Icon(Icons.system_update_alt),
                  onPressed: canUpdate
                      ? () => _act(component)
                      : () => _installComponent(component),
                )
              else
                IconButton(
                  tooltip: l10n.recheckComponent,
                  icon: const Icon(Icons.refresh),
                  onPressed: () => _refresh(component),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _packageItem(
    _Component component,
    ColorScheme scheme,
    TextTheme theme,
    AppLocalizations l10n,
  ) {
    final version = _packageStatus[component.tool] ?? l10n.notInstalled;
    return SizedBox(
      height: AppTokens.listItemHeight,
      child: Material(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                ),
                child: Icon(component.icon, color: scheme.onSecondaryContainer),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      component.name,
                      style: AppType.labelLargeEmphasized.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      version,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (version != l10n.notInstalled)
                FilledButton.tonal(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.packageUpdateExternal)),
                    );
                  },
                  child: Text(l10n.updateComponent),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.componentUpdates,
                  style: AppType.titleLargeEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.componentUpdatesSubtitle,
                  style: theme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _components.length + _packages.length + 2,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                if (index == _components.length) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                    child: Text(
                      l10n.packagesTab,
                      style: theme.titleSmall!.copyWith(color: scheme.primary),
                    ),
                  );
                }
                if (index == _components.length + 1) {
                  return SwitchListTile(
                    title: Text(l10n.includePrerelease),
                    value: ref
                        .watch(settingsProvider)
                        .updating
                        .includePrerelease,
                    onChanged: (value) async {
                      await ref
                          .read(settingsProvider.notifier)
                          .update(
                            (s) => s.copyWith(
                              updating: s.updating.copyWith(
                                includePrerelease: value,
                              ),
                            ),
                          );
                      await _checkReleases();
                    },
                  );
                }
                if (index < _components.length) {
                  return _coreItem(_components[index], scheme, theme, l10n);
                }
                return _packageItem(
                  _packages[index - _components.length - 2],
                  scheme,
                  theme,
                  l10n,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancel),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
