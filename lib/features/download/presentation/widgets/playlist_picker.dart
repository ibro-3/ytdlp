import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router.dart';
import '../../../../core/format.dart';
import '../../../../core/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../shared/state_view.dart';
import '../../../../shared/video_thumbnail.dart';
import '../../application/download_controller.dart';
import '../../data/video_info.dart';

/// Opens a routed multi-select list of playlist entries.
///
/// Routed sheets make system Back dismiss them and allow deep links. From M3
/// (components/containment.md): checkboxes plus a highlighted whole-row state,
/// never color alone.
Future<List<PlaylistEntry>?> showPlaylistPicker(
  BuildContext context,
  PlaylistInfo playlist,
) => context.openPlaylist(playlist);

/// Route content for `/download/playlist`.
class PlaylistPickerRoute extends StatelessWidget {
  const PlaylistPickerRoute({super.key, required this.playlist});

  final PlaylistInfo playlist;

  @override
  Widget build(BuildContext context) {
    final view = _PlaylistPickerView(playlist: playlist);
    final wide = MediaQuery.sizeOf(context).width >= AppTokens.wideBreakpoint;
    if (wide) {
      return Align(
        alignment: AlignmentDirectional.centerEnd,
        child: LayoutBuilder(
          builder: (context, constraints) => SizedBox(
            width: AppTokens.sideSheetMaxWidth,
            height: constraints.maxHeight,
            child: Dialog(
              backgroundColor: Theme.of(context)
                  .colorScheme
                  .surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.horizontal(
                  start: Radius.circular(AppTokens.sideSheetRadius),
                ),
              ),
              insetPadding: EdgeInsets.zero,
              child: view,
            ),
          ),
        ),
      );
    }
    return Align(
      alignment: Alignment.bottomCenter,
      child: LayoutBuilder(
        builder: (context, constraints) => ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight:
                constraints.maxHeight * AppTokens.pickerSheetMaxHeightFactor,
          ),
          child: Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppTokens.bottomSheetRadius),
            ),
            clipBehavior: Clip.antiAlias,
            child: view,
          ),
        ),
      ),
    );
  }
}

class _PlaylistPickerView extends StatefulWidget {
  const _PlaylistPickerView({required this.playlist});

  final PlaylistInfo playlist;

  @override
  State<_PlaylistPickerView> createState() => _PlaylistPickerViewState();
}

class _PlaylistPickerViewState extends State<_PlaylistPickerView> {
  Set<String> _selected = <String>{};
  int? _rangeStart;
  int? _rangeEnd;
  bool _reversed = false;

  @override
  void initState() {
    super.initState();
    _selected.addAll(widget.playlist.entries.map((entry) => entry.id));
  }

  List<PlaylistEntry> get _entries => _reversed
      ? widget.playlist.entries.reversed.toList()
      : widget.playlist.entries;

  void _toggle(int index, String id, bool? value) {
    setState(() {
      if (value == true) {
        _selected.add(id);
      } else {
        _selected.remove(id);
      }
      // Two taps define the range used by "Select between" (ytdlnis).
      if (_rangeStart == null || _rangeEnd != null) {
        _rangeStart = index;
        _rangeEnd = null;
      } else {
        _rangeEnd = index;
      }
    });
  }

  void _selectBetween() {
    final start = _rangeStart;
    final end = _rangeEnd;
    if (start == null || end == null) return;
    final from = start < end ? start : end;
    final to = start < end ? end : start;
    setState(() {
      for (var i = from; i <= to; i++) {
        _selected.add(_entries[i].id);
      }
    });
  }

  void _invert() {
    setState(() {
      _selected = _entries
          .map((e) => e.id)
          .where((id) => !_selected.contains(id))
          .toSet();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final entries = _entries;
    final allSelected = _selected.length == entries.length;

    if (entries.isEmpty) {
      return SafeArea(
        child: StateView.error(
          title: l10n.noPlaylistEntries,
          icon: Icons.playlist_remove,
        ),
      );
    }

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
                  l10n.downloadPlaylist,
                  style: AppType.titleLargeEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.playlist.title,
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
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: () => setState(() {
                    if (allSelected) {
                      _selected.clear();
                    } else {
                      _selected.addAll(entries.map((entry) => entry.id));
                    }
                  }),
                  icon: Icon(allSelected ? Icons.deselect : Icons.select_all),
                  label: Text(allSelected ? l10n.deselectAll : l10n.selectAll),
                ),
                TextButton(
                  onPressed: _invert,
                  child: Text(l10n.invertSelection),
                ),
                TextButton(
                  onPressed: _rangeStart != null && _rangeEnd != null
                      ? _selectBetween
                      : null,
                  child: Text(l10n.selectBetween),
                ),
                TextButton(
                  onPressed: () => setState(() => _reversed = !_reversed),
                  child: Text(l10n.reverseList),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: AppTokens.radiusFull,
                  ),
                  child: Text(
                    '${_selected.length}',
                    style: AppType.labelMediumEmphasized.copyWith(
                      color: scheme.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final entry = entries[index];
                final selected = _selected.contains(entry.id);
                return SizedBox(
                  height: AppTokens.listItemHeight,
                  child: Material(
                    color: selected
                        ? scheme.secondaryContainer
                        : scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      onTap: () => _toggle(index, entry.id, !selected),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          children: [
                            VideoThumbnail(
                              url: entry.thumbnailUrl,
                              size: 40,
                              icon: Icons.playlist_play,
                            ),
                            const SizedBox(width: 8),
                            Checkbox(
                              value: selected,
                              onChanged: (value) =>
                                  _toggle(index, entry.id, value),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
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
                                  if (entry.durationSeconds != null)
                                    Text(
                                      AppFormat.duration(
                                        entry.durationSeconds!,
                                        l10n,
                                      ),
                                      style: theme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Row(
              children: [
                TextButton(
                  onPressed: () => GoRouter.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _selected.isEmpty
                      ? null
                      : () => GoRouter.of(context).pop(
                          _entries
                              .where((entry) => _selected.contains(entry.id))
                              .toList(),
                        ),
                  child: Text(l10n.addToQueue(_selected.length)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Cold-start/deep-link form of the picker: `/download/playlist?url=…` has no
/// [PlaylistInfo] payload, so inspect the URL first and reuse the same routed
/// picker. The URL is validated before it reaches the engine (same boundary as
/// the share links) and every URL is still passed after `--` by yt-dlp.
class PlaylistPickerLinkRoute extends ConsumerStatefulWidget {
  const PlaylistPickerLinkRoute({super.key, required this.url});

  final String url;

  @override
  ConsumerState<PlaylistPickerLinkRoute> createState() =>
      _PlaylistPickerLinkRouteState();
}

class _PlaylistPickerLinkRouteState
    extends ConsumerState<PlaylistPickerLinkRoute> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref
            .read(downloadControllerProvider.notifier)
            .inspect(widget.url, playlist: true),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(downloadControllerProvider);
    final playlist = state.inspectedPlaylist;
    if (playlist != null) return PlaylistPickerRoute(playlist: playlist);
    if (state.error != null) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.compactMargin),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.error!,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppTokens.paneSpacer),
                FilledButton(
                  onPressed: () => context.go('/download'),
                  child: Text(l10nOf(context).backToDownloads),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
