import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/format.dart';
import '../../../../core/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/connected_button_group.dart';
import '../../../../shared/state_view.dart';
import '../../../settings/application/settings_controller.dart';
import '../../../settings/data/app_settings.dart';
import '../../data/video_info.dart';

/// Arguments for the quality bottom sheet.
class FormatPickerArgs {
  const FormatPickerArgs(this.info, this.selected, {this.onExtraArgsChanged});

  final VideoInfo info;
  final FormatOption? selected;
  final ValueChanged<String>? onExtraArgsChanged;
}

/// Opens the quality picker as a modal bottom sheet on every breakpoint.
///
/// From M3 (components/containment.md): modal bottom sheet, 28dp top corners,
/// `surface container low`, scrim, optional drag handle with a 48dp target,
/// max-width 640dp, and an initial height capped at 50% of the window.
/// **My design decision (not in M3):** M3 suggests swapping a bottom sheet for
/// a side sheet on expanded windows; here it stays a bottom sheet because a
/// quality change is a short, secondary task and the user asked for one
/// consistent interaction. Single-select rows use radio buttons so selection
/// is never shown by color alone.
Future<FormatOption?> showFormatPicker(
  BuildContext context,
  VideoInfo info, {
  FormatOption? selected,
  ValueChanged<String>? onExtraArgsChanged,
  bool? useSideSheet,
}) {
  final scheme = Theme.of(context).colorScheme;
  // M3 (layout.md): extra-large windows support a standard side sheet as a
  // third pane, max width 400dp. "My design decision (not in M3)": opt-in via
  // Settings; off keeps the documented bottom-sheet-everywhere behaviour.
  var sideSheetEnabled = false;
  try {
    sideSheetEnabled = ProviderScope.containerOf(context)
        .read(settingsProvider)
        .sideSheetFormatPicker;
  } on Object {
    // Standalone use (unit/widget tests) has no Riverpod scope; keep the sheet.
  }
  final sideSheet =
      useSideSheet ??
      (MediaQuery.sizeOf(context).width >= AppTokens.largeBreakpoint &&
          sideSheetEnabled);
  if (sideSheet) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return showGeneralDialog<FormatOption>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10nOf(context).cancel,
      barrierColor: scheme.scrim.withValues(alpha: 0.32),
      // My design decision (not in M3): M3 publishes spring tokens, not a
      // side-sheet page-transition duration for Flutter's dialog route. A
      // reduced-motion request collapses it to an immediate change.
      transitionDuration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) => Align(
        // Directional alignment mirrors the sheet in RTL layouts.
        alignment: AlignmentDirectional.centerEnd,
        child: SizedBox(
          width: AppTokens.sideSheetMaxWidth,
          child: Dialog(
            backgroundColor: scheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusDirectional.horizontal(
                start: Radius.circular(AppTokens.sideSheetRadius),
              ),
            ),
            insetPadding: EdgeInsets.zero,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight:
                    MediaQuery.sizeOf(context).height *
                    AppTokens.pickerSheetMaxHeightFactor,
              ),
              child: FormatPickerSheet(
                args: FormatPickerArgs(
                  info,
                  selected,
                  onExtraArgsChanged: onExtraArgsChanged,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  return showModalBottomSheet<FormatOption>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: scheme.surfaceContainerLow,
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
      child: FormatPickerSheet(
        args: FormatPickerArgs(
          info,
          selected,
          onExtraArgsChanged: onExtraArgsChanged,
        ),
      ),
    ),
  );
}

/// Sheet content for the quality picker (also usable directly in tests).
class FormatPickerSheet extends StatelessWidget {
  const FormatPickerSheet({super.key, required this.args});

  final FormatPickerArgs args;

  @override
  Widget build(BuildContext context) => _FormatPickerView(
    info: args.info,
    initial: args.selected,
    onExtraArgsChanged: args.onExtraArgsChanged,
  );
}

class _FormatPickerView extends StatefulWidget {
  const _FormatPickerView({
    required this.info,
    this.initial,
    this.onExtraArgsChanged,
  });

  final VideoInfo info;
  final FormatOption? initial;
  final ValueChanged<String>? onExtraArgsChanged;

  @override
  State<_FormatPickerView> createState() => _FormatPickerViewState();
}

class _FormatPickerViewState extends State<_FormatPickerView> {
  late String _tab;
  String? _selectedId;
  String? _audioId;
  bool _merge = false;
  String _extraArgs = '';
  final _extraArgsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tab = 'recommended';
    _selectedId = widget.initial?.id;
  }

  @override
  void dispose() {
    _extraArgsController.dispose();
    super.dispose();
  }

  List<FormatOption> get _presets =>
      _buildPresets(widget.info, l10nOf(context));

  List<FormatOption> get _allFormats {
    // Standalone widget tests can render the sheet without a ProviderScope.
    FormatSettings prefs;
    try {
      prefs = ProviderScope.containerOf(context).read(settingsProvider).format;
    } on Object {
      prefs = const FormatSettings();
    }
    var formats = [...widget.info.formats];
    switch (prefs.formatFilter) {
      case 'suggested':
        formats = formats
            .where((f) => f.isAudioOnly || (f.height ?? 0) >= 240)
            .toList();
      case 'smallestPerResolution':
        final best = <int?, FormatOption>{};
        for (final format in formats) {
          final previous = best[format.height];
          if (previous == null ||
              (format.fileSizeBytes ?? double.maxFinite) <
                  (previous.fileSizeBytes ?? double.maxFinite)) {
            best[format.height] = format;
          }
        }
        formats = best.values.toList();
    }
    formats.sort((a, b) {
      final aRank = _rank(a);
      final bRank = _rank(b);
      if (aRank != bRank) return bRank.compareTo(aRank);
      switch (prefs.formatOrder) {
        case 'container':
          return a.extension.compareTo(b.extension);
        case 'codec':
          return (a.vcodec ?? a.acodec ?? '').compareTo(
            b.vcodec ?? b.acodec ?? '',
          );
        case 'id':
          return a.id.compareTo(b.id);
        case 'size':
          return (b.fileSizeBytes ?? 0).compareTo(a.fileSizeBytes ?? 0);
        default:
          return (b.height ?? 0).compareTo(a.height ?? 0);
      }
    });
    return formats;
  }

  static int _rank(FormatOption f) {
    if (f.tier == 'best') return 3;
    if (f.hasVideo == true && f.hasAudio == true) return 2;
    if (f.isVideoOnly) return 1;
    return 0;
  }

  /// Design decision (not in M3): the yt-dlp selector strings below are a
  /// product choice. M3 publishes no format-selection semantics.
  static List<FormatOption> _buildPresets(
    VideoInfo info,
    AppLocalizations l10n,
  ) {
    final presets = <FormatOption>[];
    final heights = <int>{};
    for (final format in info.formats) {
      if (format.height != null && format.hasVideo == true) {
        heights.add(format.height!);
      }
    }
    final sorted = heights.toList()..sort((a, b) => b.compareTo(a));
    presets.add(
      FormatOption(
        id: 'bestvideo+bestaudio/best',
        label: l10n.formatBestQuality,
        extension: 'mp4',
        tier: 'best',
      ),
    );
    for (final height in sorted.take(4)) {
      presets.add(
        FormatOption(
          id: 'bestvideo[height<=$height]+bestaudio/best',
          label: '${height}p',
          extension: 'mp4',
          tier: 'video',
          height: height,
        ),
      );
    }
    final audio = info.formats.where((f) => f.isAudioOnly).firstOrNull;
    if (audio != null) {
      presets.add(
        FormatOption(
          id: 'bestaudio/best',
          label: l10n.formatAudioOnly,
          extension: audio.extension,
          tier: 'audio',
          hasVideo: false,
          hasAudio: true,
        ),
      );
    }
    return presets;
  }

  /// Extra args must be empty or start with `--` (per spec validation).
  bool get _extraArgsValid =>
      _extraArgs.trim().isEmpty || _extraArgs.trim().startsWith('--');

  FormatOption? get _selected {
    final id = _selectedId;
    if (id == null) return null;
    final base = [
      ..._presets,
      ..._allFormats,
    ].where((f) => f.id == id).firstOrNull;
    if (base == null) return null;
    if (_merge && base.isVideoOnly && _audioId != null) {
      final l10n = l10nOf(context);
      return base.copyWith(
        id: '$id+$_audioId',
        label: l10n.formatPlusAudio(base.label, l10n.formatAudio),
        tier: 'merged',
        hasAudio: true,
      );
    }
    return base;
  }

  List<FormatOption> get _audioFormats =>
      widget.info.formats.where((f) => f.hasAudio == true).toList();

  void _confirm() {
    final selected = _selected;
    if (selected == null) return;
    Navigator.of(context).pop(selected);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final options = _tab == 'recommended' ? _presets : _allFormats;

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
                  l10n.chooseQuality,
                  style: AppType.titleLargeEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.info.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConnectedButtonGroup<String>(
              options: [
                ('recommended', l10n.recommended),
                ('all', l10n.allFormats),
              ],
              selected: _tab,
              onChanged: (value) => setState(() => _tab = value),
            ),
          ),
          const SizedBox(height: 12),
          Flexible(
            child: options.isEmpty
                ? StateView.empty(
                    title: l10n.noFormats,
                    icon: Icons.video_file_outlined,
                  )
                : RadioGroup<String>(
                    groupValue: _selectedId,
                    onChanged: (value) => setState(() => _selectedId = value),
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: options.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 4),
                      itemBuilder: (context, index) {
                        final format = options[index];
                        return _FormatRow(
                          format: format,
                          selected: format.id == _selectedId,
                          onTap: () => setState(() => _selectedId = format.id),
                        );
                      },
                    ),
                  ),
          ),
          if (_selected?.isVideoOnly == true) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SwitchListTile(
                title: Text(l10n.mergeWithAudio),
                value: _merge,
                onChanged: (value) => setState(() {
                  _merge = value;
                  if (value) _audioId ??= _audioFormats.firstOrNull?.id;
                }),
              ),
            ),
            if (_merge)
              Padding(
                padding: const EdgeInsets.fromLTRB(40, 0, 24, 8),
                child: DropdownButton<String>(
                  value: _audioId,
                  isExpanded: true,
                  items: [
                    for (final audio in _audioFormats)
                      DropdownMenuItem<String>(
                        value: audio.id,
                        child: Text(
                          '${audio.label} · ${audio.extension}'
                          '${audio.fileSizeBytes == null ? '' : ' · ${AppFormat.bytes(audio.fileSizeBytes!, l10n)}'}',
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => _audioId = value),
                ),
              ),
          ],
          // Extra args field (Phase 1 - Power user feature)
          if (widget.onExtraArgsChanged != null) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                controller: _extraArgsController,
                decoration: InputDecoration(
                  labelText: l10n.extraArgs,
                  hintText: l10n.extraArgsHint,
                  prefixIcon: const Icon(Icons.terminal),
                  filled: true,
                  fillColor: scheme.surfaceContainerHighest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    borderSide: BorderSide.none,
                  ),
                  errorText:
                      _extraArgs.isNotEmpty && !_extraArgs.startsWith('--')
                      ? l10n.extraArgsInvalid
                      : null,
                ),
                onChanged: (value) {
                  setState(() => _extraArgs = value);
                  widget.onExtraArgsChanged?.call(value);
                },
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  height: 20 / 14,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _selected == null || !_extraArgsValid
                      ? null
                      : _confirm,
                  child: Text(l10n.useFormat),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FormatRow extends StatelessWidget {
  const _FormatRow({
    required this.format,
    required this.selected,
    required this.onTap,
  });

  final FormatOption format;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final details = <String>[
      format.extension,
      if (format.fps != null) l10n.fpsUnit(format.fps!),
      if (format.bitrateKbps != null) l10n.bitrateUnit(format.bitrateKbps!),
      if (format.note != null && format.note!.isNotEmpty) format.note!,
    ];

    return SizedBox(
      height: AppTokens.listItemHeight,
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(
                  format.isAudioOnly ? Icons.audiotrack : Icons.movie_outlined,
                  color: selected
                      ? scheme.onSecondaryContainer
                      : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        format.label,
                        style:
                            (selected
                                    ? AppType.labelLargeEmphasized
                                    : theme.labelLarge)
                                ?.copyWith(
                                  color: selected
                                      ? scheme.onSecondaryContainer
                                      : scheme.onSurface,
                                ),
                      ),
                      Text(
                        details.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (format.fileSizeBytes != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      AppFormat.bytes(format.fileSizeBytes!, l10n),
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                Radio<String>(value: format.id),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
