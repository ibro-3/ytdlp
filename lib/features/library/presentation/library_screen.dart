import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/format.dart';
import '../../../core/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/data/app_settings.dart';
import '../../../shared/pane_drag_handle.dart';
import '../../../shared/spring_in.dart';
import '../../../shared/video_thumbnail.dart';
import '../../settings/application/settings_controller.dart';
import 'library_actions.dart';
import '../../download/application/download_controller.dart';
import '../../download/data/download_task.dart';

/// From M3 (components/containment.md): filter/sort controls sit outside the
/// card collection. **My design decision (not in M3):** one menu picks the key
/// and a paired toggle icon button flips the direction, instead of four
/// pre-combined menu entries.
enum _SortBy { date, name, size }

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key, this.initialDetailId});

  /// A deep-linked `/library?detail=<id>` selection. On wide windows the
  /// M3 list-detail layout selects it inline; on compact windows the routed
  /// `/library/:id` detail page handles it instead.
  final String? initialDetailId;

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  final _search = TextEditingController();
  _SortBy _sort = _SortBy.date;
  bool _sortAscending = false;
  String? _selectedId;
  // "My design decision (not in M3)": filter chips (All/Video/Audio).
  String _filter = 'all';

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialDetailId;
  }

  @override
  void didUpdateWidget(covariant LibraryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialDetailId != oldWidget.initialDetailId) {
      setState(() => _selectedId = widget.initialDetailId);
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Adaptive decisions come from the space this widget actually gets,
        // not from the physical device or its orientation.
        return _body(context, constraints.maxWidth);
      },
    );
  }

  Widget _body(BuildContext context, double maxWidth) {
    // Adaptive decisions come from LayoutBuilder constraints, never from
    // hardware type or orientation (M3, layout.md).
    final wide = maxWidth >= AppTokens.wideBreakpoint;
    final margin = wide ? AppTokens.wideMargin : AppTokens.compactMargin;
    final state = ref.watch(downloadControllerProvider);
    final settings = ref.watch(settingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);

    final completed = state.tasks
        .where((task) => task.status == DownloadStatus.completed)
        .toList();

    final query = _search.text.trim().toLowerCase();
    final visible = completed.where((task) {
      if (query.isNotEmpty &&
          !task.title.toLowerCase().contains(query) &&
          !(task.playlistTitle ?? '').toLowerCase().contains(query)) {
        return false;
      }
      // Filter by type using the task's format extension.
      if (_filter == 'video') {
        final ext = task.formatExtension?.toLowerCase() ?? '';
        return ext != 'm4a' && ext != 'mp3' && ext != 'wav' && ext != 'ogg';
      }
      if (_filter == 'audio') {
        final ext = task.formatExtension?.toLowerCase() ?? '';
        return ext == 'm4a' ||
            ext == 'mp3' ||
            ext == 'wav' ||
            ext == 'ogg' ||
            task.formatTier == 'audio';
      }
      return true;
    }).toList();
    final direction = _sortAscending ? 1 : -1;
    switch (_sort) {
      case _SortBy.date:
        visible.sort((a, b) => direction * a.createdAt.compareTo(b.createdAt));
      case _SortBy.name:
        visible.sort(
          (a, b) =>
              direction *
              a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
      case _SortBy.size:
        visible.sort(
          (a, b) =>
              direction * (a.totalBytes ?? 0).compareTo(b.totalBytes ?? 0),
        );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBar(
          automaticallyImplyLeading: false,
          title: Text(l10n.library),
          backgroundColor: scheme.surface,
          surfaceTintColor: Colors.transparent,
          actions: const [],
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(margin, 0, margin, 8),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // M3 Expressive "contained" search: persistent filled
              // container, surface container high, rounded shape, leading
              // search icon, hinted text, optional trailing clear when
              // populated. Bounded max width so it isn't crammed or stretched.
              final searchField = ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: TextField(
                  controller: _search,
                  focusNode: ref.watch(librarySearchFocusProvider),
                  textInputAction: TextInputAction.search,
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    labelText: l10n.searchDownloads,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            tooltip: l10n.clearSearch,
                            onPressed: () => setState(() => _search.clear()),
                          ),
                    filled: true,
                    fillColor: scheme.surfaceContainerHigh,
                    border: OutlineInputBorder(
                      borderRadius: AppTokens.radiusFull,
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              );

              // Sorting in its own dropdown (filters are reverted to buttons
              // below the search bar). Uses MenuAnchor + MenuItemButton(
              // closeOnActivate: false) so the menu STAYS OPEN after a choice.
              final sortKeys = {
                _SortBy.date: l10n.sortDate,
                _SortBy.name: l10n.sortName,
                _SortBy.size: l10n.sortSize,
              };
              final sortMenu = MenuAnchor(
                alignmentOffset: const Offset(0, 8),
                semanticLabel: l10n.sortDownloads,
                menuChildren: [
                  _menuSection(l10n.sortDownloads),
                  for (final entry in sortKeys.entries)
                    _checkItem(
                      entry.value,
                      _sort == entry.key,
                      _sortIconFor(entry.key),
                      () => setState(() => _sort = entry.key),
                    ),
                  const Divider(),
                  // Direction split into separate Ascending / Descending.
                  _checkItem(
                    l10n.sortAscending,
                    _sortAscending,
                    const Icon(Icons.arrow_upward, size: 18),
                    () => setState(() => _sortAscending = true),
                  ),
                  _checkItem(
                    l10n.sortDescending,
                    !_sortAscending,
                    const Icon(Icons.arrow_downward, size: 18),
                    () => setState(() => _sortAscending = false),
                  ),
                ],
                builder: (context, controller, child) => IconButton.filledTonal(
                  tooltip: l10n.sortDownloads,
                  icon: const Icon(Icons.sort),
                  onPressed: () => controller.isOpen
                      ? controller.close()
                      : controller.open(),
                ),
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: searchField),
                      const SizedBox(width: 8),
                      sortMenu,
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Filters reverted to buttons (chips) below the search bar.
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final entry in [
                          ('all', l10n.filterAll),
                          ('video', l10n.filterVideo),
                          ('audio', l10n.filterAudio),
                        ])
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: FilterChip(
                              label: Text(entry.$2),
                              selected: _filter == entry.$1,
                              onSelected: (_) =>
                                  setState(() => _filter = entry.$1),
                              showCheckmark: false,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Expanded(
          child: wide
              ? _wideList(visible, completed.isEmpty, settings, maxWidth, l10n)
              : _list(
                  visible,
                  completed.isEmpty,
                  wide,
                  settings.libraryLayout,
                  margin: margin,
                ),
        ),
      ],
    );
  }

  /// M3 list-detail at expanded and above: a fixed supporting pane next to a
  /// flexible list, separated by a resizable drag handle. From M3 (layout.md)
  /// the fixed pane is 360dp at expanded and 412dp at large; "my design
  /// decision (not in M3)" is the drag/snap/collapse behaviour and persistence.
  Widget _wideList(
    List<DownloadTask> visible,
    bool libraryEmpty,
    AppSettings settings,
    double maxWidth,
    AppLocalizations l10n,
  ) {
    final large = maxWidth >= AppTokens.largeBreakpoint;
    final availableWidth =
        maxWidth - 2 * AppTokens.wideMargin - AppTokens.paneSpacer;
    final defaultPaneWidth = large
        ? AppTokens.fixedPaneWidthLarge
        : AppTokens.supportingPaneWidth;
    final paneMax = math.min(
      availableWidth - AppTokens.paneMinPrimaryWidth,
      availableWidth * AppTokens.supportingPaneMaxFraction,
    );
    final collapsed = settings.supportingPaneCollapsed;
    final paneWidth = collapsed
        ? 0.0
        : math.min(
            math.max(
              settings.supportingPaneWidth ?? defaultPaneWidth,
              AppTokens.paneMinWidth,
            ),
            paneMax,
          );

    void snap() {
      final notifier = ref.read(settingsProvider.notifier);
      final current =
          ref.read(settingsProvider).supportingPaneWidth ?? defaultPaneWidth;
      final snapped = AppTokens.snapPaneWidth(
        width: current,
        defaultWidth: defaultPaneWidth,
        maxWidth: paneMax,
      );
      if ((snapped - current).abs() > 0.5) {
        unawaited(notifier.setSupportingPaneWidth(snapped));
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _list(
            visible,
            libraryEmpty,
            true,
            settings.libraryLayout,
            margin: AppTokens.wideMargin,
          ),
        ),
        if (collapsed)
          Tooltip(
            message: l10n.expandPane,
            child: IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => unawaited(
                ref.read(settingsProvider.notifier).toggleSupportingPane(),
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
              ref.read(settingsProvider.notifier).setSupportingPaneWidth(width),
            ),
            onResizeEnd: snap,
            onToggle: () => unawaited(
              ref.read(settingsProvider.notifier).toggleSupportingPane(),
            ),
          ),
          SizedBox(width: paneWidth, child: _supportingPane(visible)),
        ],
      ],
    );
  }

  /// Icon-only M3 menu item: 48dp target, 24dp icon. [label] is exposed to
  /// assistive technology but is intentionally not painted in the menu.

  Widget _list(
    List<DownloadTask> visible,
    bool libraryEmpty,
    bool wide,
    int layout, {
    required double margin,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);
    if (visible.isEmpty) {
      return SpringIn(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                libraryEmpty ? Icons.video_library_outlined : Icons.search_off,
                size: 56,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(
                libraryEmpty
                    ? l10n.nothingDownloadedYet
                    : l10n.noMatchingDownloads,
                style: AppType.titleMediumEmphasized.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                libraryEmpty
                    ? l10n.finishedDownloadsAppearHere
                    : l10n.tryDifferentSearch,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      );
    }
    // Layout variants: 0=list, 1=grid, 2=compact. "My design decision (not in
    // M3)": a user-selected layout overrides the responsive default so the
    // preference follows the user across device widths.
    if (layout == 1) {
      return GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: margin, vertical: 16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 400,
          mainAxisSpacing: AppTokens.radiusSm,
          crossAxisSpacing: AppTokens.radiusSm,
          mainAxisExtent: 88,
        ),
        itemCount: visible.length,
        itemBuilder: (context, index) {
          final task = visible[index];
          return _LibraryItem(
            task: task,
            selected: task.id == _selectedId,
            onOpenDetails: () => wide
                ? setState(() => _selectedId = task.id)
                : _showDetails(context, task, wide: wide),
          );
        },
      );
    }
    if (layout == 2) {
      // Compact layout: denser rows with no separator, smaller extent.
      return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: margin, vertical: 16),
        itemCount: visible.length,
        itemBuilder: (context, index) {
          final task = visible[index];
          return SizedBox(
            height: 64,
            child: _LibraryItem(
              task: task,
              selected: task.id == _selectedId && wide,
              onOpenDetails: () => wide
                  ? setState(() => _selectedId = task.id)
                  : _showDetails(context, task, wide: wide),
            ),
          );
        },
      );
    }
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: margin, vertical: 16),
      itemCount: visible.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppTokens.radiusSm),
      itemBuilder: (context, index) {
        final task = visible[index];
        return _LibraryItem(
          task: task,
          selected: task.id == _selectedId,
          onOpenDetails: () => wide
              ? setState(() => _selectedId = task.id)
              : _showDetails(context, task, wide: wide),
        );
      },
    );
  }

  /// From M3 (layout.md): expanded windows use a list-detail canonical layout;
  /// the supporting pane shows the selection without covering the list.
  Widget _supportingPane(List<DownloadTask> visible) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);
    final selected = visible
        .where((task) => task.id == _selectedId)
        .firstOrNull;
    if (selected == null) {
      return Container(
        padding: const EdgeInsets.all(AppTokens.radiusLg),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.touch_app_outlined,
              size: 40,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.selectDownloadForDetails,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }
    return Card(
      child: LibraryDetailsView(
        task: selected,
        onAction: (action) => _handleAction(context, selected, action),
      ),
    );
  }

  /// Opens the detail view as a route above the shell so system Back closes
  /// it and `/library/:id` can be deep-linked.
  Future<void> _showDetails(
    BuildContext context,
    DownloadTask task, {
    required bool wide,
  }) async => context.openLibraryDetail(task.id);

  Future<void> _handleAction(
    BuildContext context,
    DownloadTask task,
    String action,
  ) => LibraryActions.handle(context, ref, task, action);

  Widget _menuSection(String title) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
    child: Text(title, style: Theme.of(context).textTheme.labelLarge),
  );

  Widget _checkItem(
    String label,
    bool selected,
    Widget? leading,
    VoidCallback onPressed,
  ) {
    return MenuItemButton(
      closeOnActivate: false,
      leadingIcon: leading,
      trailingIcon: selected ? const Icon(Icons.check, size: 18) : null,
      onPressed: onPressed,
      child: Text(label),
    );
  }

  Icon _sortIconFor(_SortBy key) => Icon(switch (key) {
    _SortBy.date => Icons.calendar_today_outlined,
    _SortBy.name => Icons.sort_by_alpha,
    _SortBy.size => Icons.storage_outlined,
  }, size: 18);
}

class LibraryDetailsView extends StatelessWidget {
  const LibraryDetailsView({
    super.key,
    required this.task,
    required this.onAction,
  });

  final DownloadTask task;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final size = task.totalBytes ?? task.bytesDownloaded;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              task.title,
              style: AppType.titleLargeEmphasized.copyWith(
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              [
                task.formatLabel ?? task.formatId,
                if (size != null) AppFormat.bytes(size, l10n),
                if (task.playlistTitle != null)
                  l10n.partOf(task.playlistIndex ?? 1, task.playlistTitle!),
              ].join(' · '),
              style: theme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            if (task.filePath != null) ...[
              const SizedBox(height: 4),
              Text(
                task.filePath!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => onAction('open'),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(l10n.open),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => onAction('share'),
                  icon: const Icon(Icons.share),
                  label: Text(l10n.share),
                ),
                OutlinedButton.icon(
                  onPressed: () => onAction('rename'),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l10n.rename),
                ),
                TextButton.icon(
                  onPressed: () => onAction('delete'),
                  icon: Icon(Icons.delete_outline, color: scheme.error),
                  label: Text(
                    l10n.delete,
                    style: TextStyle(color: scheme.error),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LibraryItem extends StatelessWidget {
  const _LibraryItem({
    required this.task,
    required this.selected,
    required this.onOpenDetails,
  });

  final DownloadTask task;
  final bool selected;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final size = task.totalBytes ?? task.bytesDownloaded;
    return Card(
      color: selected ? scheme.secondaryContainer : scheme.surfaceContainerLow,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        onTap: onOpenDetails,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.radiusLg,
            vertical: AppTokens.radiusSm,
          ),
          child: Row(
            children: [
              VideoThumbnail(
                url: task.thumbnailUrl,
                size: AppTokens.thumbnailSizeMedium,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppType.titleMediumEmphasized.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        task.formatLabel ?? task.formatId,
                        if (size != null) AppFormat.bytes(size, l10n),
                        AppFormat.date(task.createdAt, l10n),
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
              Builder(
                builder: (context) {
                  final action = ProviderScope.containerOf(context)
                      .read(settingsProvider)
                      .behavior
                      .quickAction;
                  final share = action == 'share';
                  return Tooltip(
                    message: share ? l10n.share : l10n.open,
                    child: InkWell(
                      onTap: () => share
                          ? LibraryActions.share(task)
                          : LibraryActions.open(task),
                      // M3 (layout.md): keep a 48x48dp target though the icon
                      // stays 20dp.
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: Icon(
                            share ? Icons.share_outlined : Icons.open_in_new,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
