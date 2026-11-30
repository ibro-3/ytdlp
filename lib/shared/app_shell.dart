import 'dart:async';

import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n.dart';
import '../core/theme/app_tokens.dart';
import '../l10n/app_localizations.dart';
import '../features/download/application/download_controller.dart';
import '../features/download/data/download_task.dart';
import '../features/settings/application/settings_controller.dart';

/// Adaptive scaffold shell.
///
/// From M3 (layout.md): navigation rail on expanded and larger windows,
/// navigation bar on compact/medium; body uses `surface`, navigation uses
/// `surface container` at every breakpoint. The swap happens at 840dp.
/// At extra-large (≥1600dp) the rail expands to show labels alongside icons
/// (M3: expanded rail replaces navigation drawer).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }

  /// Resolves the visible destination order from persisted preference.
  /// Empty list means all three destinations in default order.
  /// "My design decision (not in M3)": hiding a destination is expressed by
  /// omitting it from the order list.
  static const _branchById = {'download': 0, 'library': 1, 'settings': 2};

  List<int> _visibleBranches(List<String> order) {
    if (order.isEmpty) return [0, 1, 2];
    return order
        .where((key) => _branchById.containsKey(key))
        .map((key) => _branchById[key]!)
        .toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(downloadControllerProvider);
    final settings = ref.watch(settingsProvider);
    final active = state.tasks
        .where((task) => task.status != DownloadStatus.completed)
        .length;
    final branches = _visibleBranches(settings.navOrder);
    // M3: a badge on a navigation destination is hidden once selected.
    final showBadge = active > 0 && navigationShell.currentIndex != 0;

    // Keyboard parity for desktop: branch switching and focus dismissal.
    // "My design decision (not in M3)": digits map to *visible positions*, not
    // branch indices, so a reordered/hidden destination stays predictable;
    // a digit for a hidden destination is a no-op.
    void selectPosition(int position) {
      if (position >= 0 && position < branches.length) {
        _onDestinationSelected(branches[position]);
      }
    }

    // Text-field focus shortcuts (Ctrl+N / Ctrl+L) live at the app level in
    // app.dart so they also fire when focus is inside a text field.
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.digit1, control: true): () =>
            selectPosition(0),
        const SingleActivator(LogicalKeyboardKey.digit1, meta: true): () =>
            selectPosition(0),
        const SingleActivator(LogicalKeyboardKey.digit2, control: true): () =>
            selectPosition(1),
        const SingleActivator(LogicalKeyboardKey.digit2, meta: true): () =>
            selectPosition(1),
        const SingleActivator(LogicalKeyboardKey.digit3, control: true): () =>
            selectPosition(2),
        const SingleActivator(LogicalKeyboardKey.digit3, meta: true): () =>
            selectPosition(2),
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            FocusScope.of(context).unfocus(),
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= AppTokens.wideBreakpoint;
          final extraWide =
              constraints.maxWidth >= AppTokens.extraLargeBreakpoint;
          final scheme = Theme.of(context).colorScheme;
          final l10n = l10nOf(context);
          // M3 (components/navigation.md): the expanded rail replaces the
          // deprecated navigation drawer. "My design decision (not in M3)":
          // `auto` keeps the existing expand-at-1600dp behaviour; the user can
          // pin the rail collapsed or expanded at any wide size.
          final railExpanded = switch (settings.railMode) {
            'expanded' => true,
            'collapsed' => false,
            _ => extraWide,
          };
          // Map display position -> branch index for the reordered nav.
          final selectedPosition = branches.indexOf(
            navigationShell.currentIndex,
          );
          void onSelected(int position) {
            if (position >= 0 && position < branches.length) {
              _onDestinationSelected(branches[position]);
            }
          }

          return Scaffold(
            body: wide
                ? Row(
                    children: [
                      NavigationRail(
                        backgroundColor: scheme.surfaceContainer,
                        selectedIndex: selectedPosition < 0
                            ? 0
                            : selectedPosition,
                        onDestinationSelected: onSelected,
                        // When extended, labelType must be none; labels come
                        // from NavigationRailDestination.label.
                        extended: railExpanded,
                        labelType: railExpanded
                            ? NavigationRailLabelType.none
                            : NavigationRailLabelType.all,
                        leading: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppTokens.wideMargin,
                                bottom: AppTokens.wideMargin,
                              ),
                              child: Icon(
                                Icons.movie_filter_rounded,
                                color: scheme.primary,
                                size: 32,
                              ),
                            ),
                            // M3: the expanded rail opens from a menu icon.
                            IconButton(
                              tooltip: l10n.toggleNavigationRail,
                              icon: Icon(
                                railExpanded ? Icons.menu_open : Icons.menu,
                              ),
                              onPressed: () => unawaited(
                                ref
                                    .read(settingsProvider.notifier)
                                    .setRailMode(
                                      railExpanded ? 'collapsed' : 'expanded',
                                    ),
                              ),
                            ),
                          ],
                        ),
                        destinations: [
                          for (final branch in branches)
                            _railDestination(
                              branch,
                              l10n,
                              showBadge,
                              active,
                              context,
                              scheme,
                              railExpanded,
                            ),
                        ],
                      ),
                      VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: scheme.outlineVariant,
                      ),
                      Expanded(child: navigationShell),
                    ],
                  )
                : navigationShell,
            bottomNavigationBar: wide
                ? null
                : NavigationBar(
                    selectedIndex: selectedPosition < 0 ? 0 : selectedPosition,
                    onDestinationSelected: onSelected,
                    destinations: [
                      for (final branch in branches)
                        _navDestination(
                          branch,
                          l10n,
                          showBadge,
                          active,
                          context,
                          scheme,
                        ),
                    ],
                  ),
          );
        },
      ),
    );
  }

  NavigationRailDestination _railDestination(
    int branch,
    AppLocalizations l10n,
    bool showBadge,
    int active,
    BuildContext context,
    ColorScheme scheme,
    bool railExpanded,
  ) {
    // M3: in expanded rail, badges sit next to the label text (not on the icon).
    // We build a combined label widget with an optional badge.
    Widget labelWithBadge(int branch, String label, bool showBadge, int count) {
      if (!railExpanded || !showBadge || branch != 0) {
        return Text(label);
      }
      final badgeLabel = count > 999 ? '999+' : '$count';
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: 4),
          Badge(
            backgroundColor: scheme.error,
            label: Text(
              badgeLabel,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: scheme.onError),
            ),
            padding: const EdgeInsets.all(2),
            child: const SizedBox.shrink(),
          ),
        ],
      );
    }

    return switch (branch) {
      0 => NavigationRailDestination(
        icon: _badge(
          context,
          const Icon(Icons.download_outlined),
          showBadge && !railExpanded,
          active,
          scheme,
        ),
        selectedIcon: const Icon(Icons.download),
        label: labelWithBadge(0, l10n.download, showBadge, active),
      ),
      1 => NavigationRailDestination(
        icon: const Icon(Icons.video_library_outlined),
        selectedIcon: const Icon(Icons.video_library),
        label: labelWithBadge(1, l10n.library, showBadge, active),
      ),
      _ => NavigationRailDestination(
        icon: const Icon(Icons.settings_outlined),
        selectedIcon: const Icon(Icons.settings),
        label: labelWithBadge(2, l10n.settings, showBadge, active),
      ),
    };
  }

  NavigationDestination _navDestination(
    int branch,
    AppLocalizations l10n,
    bool showBadge,
    int active,
    BuildContext context,
    ColorScheme scheme,
  ) {
    return switch (branch) {
      0 => NavigationDestination(
        icon: _badge(
          context,
          const Icon(Icons.download_outlined),
          showBadge,
          active,
          scheme,
        ),
        selectedIcon: const Icon(Icons.download),
        label: l10n.download,
      ),
      1 => NavigationDestination(
        icon: const Icon(Icons.video_library_outlined),
        selectedIcon: const Icon(Icons.video_library),
        label: l10n.library,
      ),
      _ => NavigationDestination(
        icon: const Icon(Icons.settings_outlined),
        selectedIcon: const Icon(Icons.settings),
        label: l10n.settings,
      ),
    };
  }

  /// From M3: large badge, 8dp radius, 16dp container, `error` container with
  /// `on error` text, anchored at the icon's upper trailing edge. The label
  /// uses the theme's `labelSmall` role; counts above 999 are abbreviated
  /// because M3 caps the label at four characters.
  Widget _badge(
    BuildContext context,
    Icon icon,
    bool visible,
    int count,
    ColorScheme scheme,
  ) {
    if (!visible) return icon;
    final label = count > 999 ? '999+' : '$count';
    return Badge(
      backgroundColor: scheme.error,
      label: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: scheme.onError),
      ),
      padding: const EdgeInsets.all(2),
      child: icon,
    );
  }
}
