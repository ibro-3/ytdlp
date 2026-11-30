import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'deep_link.dart';
import 'url_validation.dart';
import '../features/download/data/video_info.dart';
import '../features/download/presentation/download_screen.dart';
import '../features/download/presentation/widgets/playlist_picker.dart';
import '../features/download/presentation/observe_sources_screen.dart';
import '../features/settings/presentation/cookies_screen.dart';
import '../features/settings/presentation/logs_screen.dart';
import '../features/settings/presentation/options_screen.dart';
import '../features/library/presentation/library_detail_screen.dart';
import '../features/library/presentation/library_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/settings/presentation/terminal_screen.dart';
import '../features/settings/presentation/files_manager_screen.dart';
import '../shared/app_shell.dart';
import 'l10n.dart';
import 'theme/app_tokens.dart';

/// Overlay routes (pickers, detail) push above the shell on this navigator.
final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Typed navigation helpers for routes that carry non-URL state.
///
/// "My design decision (not in M3)": a thin extension instead of bare
/// `context.push(...)` calls, so the payload type lives at one place and a
/// route reached without its payload (a restored history entry, or a
/// hand-typed location) falls back to the 404 screen instead of throwing on
/// `state.extra!`.
extension SnarfNavigation on BuildContext {
  Future<List<PlaylistEntry>?> openPlaylist(PlaylistInfo playlist) {
    // Carry the source URL in the location too, so a hand-typed or cold-start
    // deep link can re-inspect the playlist; `extra` stays the fast in-app path.
    final url = playlist.url;
    final location = url == null
        ? '/download/playlist'
        : '/download/playlist?url=${Uri.encodeComponent(url)}';
    return push(location, extra: playlist);
  }

  void openLibraryDetail(String taskId) {
    // M3 list-detail: two panes on wide windows, a pushed detail page on
    // compact ones (with system Back returning to the list).
    final wide = MediaQuery.sizeOf(this).width >= AppTokens.wideBreakpoint;
    if (wide) {
      go('/library?detail=$taskId');
    } else {
      push('/library/$taskId');
    }
  }

  void openSettings() => push('/settings');
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: IncomingLink.initialUrl == null
        ? '/download'
        : downloadRouteFor(IncomingLink.initialUrl!),
    errorBuilder: (context, state) => _NotFoundScreen(state: state),
    // Keep a hand-typed root location inside the shell instead of showing 404.
    redirect: (context, state) {
      if (state.uri.path == '/') return '/download';
      return null;
    },
    routes: [
      GoRoute(
        name: 'filesManager',
        path: '/files-manager',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const FilesManagerScreen(),
      ),
      GoRoute(
        name: 'allOptions',
        path: '/settings/options',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const OptionsScreen(),
      ),
      GoRoute(
        name: 'cookies',
        path: '/cookies',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const CookiesScreen(),
      ),
      GoRoute(
        name: 'terminal',
        path: '/terminal',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const TerminalScreen(),
      ),
      GoRoute(
        name: 'logs',
        path: '/logs',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const LogsScreen(),
      ),
      GoRoute(
        name: 'observeSources',
        path: '/observe-sources',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ObserveSourcesScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: 'download',
                path: '/download',
                builder: (context, state) => DownloadScreen(
                  initialUrl: state.uri.queryParameters['url'],
                ),
                routes: [
                  GoRoute(
                    name: 'playlistPicker',
                    path: 'playlist',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) {
                      final extra = state.extra;
                      if (extra is PlaylistInfo) {
                        return PlaylistPickerRoute(playlist: extra);
                      }
                      final url = state.uri.queryParameters['url'];
                      if (url != null && UrlValidation.validate(url) == null) {
                        return PlaylistPickerLinkRoute(url: url);
                      }
                      return _NotFoundScreen(state: state);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: 'library',
                path: '/library',
                builder: (context, state) => LibraryScreen(
                  initialDetailId: state.uri.queryParameters['detail'],
                ),
                routes: [
                  GoRoute(
                    name: 'libraryDetail',
                    path: ':id',
                    parentNavigatorKey: rootNavigatorKey,
                    // M3 list-detail: on wide windows select inline in the
                    // library pane rather than pushing an empty route above
                    // the shell. Compact windows keep a real detail page.
                    redirect: (context, state) {
                      final wide =
                          MediaQuery.sizeOf(context).width >=
                          AppTokens.wideBreakpoint;
                      if (!wide) return null;
                      return '/library?detail=${state.pathParameters['id']}';
                    },
                    builder: (context, state) => LibraryDetailScreen(
                      taskId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: 'settings',
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Small 404 screen used by [GoRouter.errorBuilder].
///
/// Keeps the M3 surface palette and the app's spacing tokens, and always
/// offers a way back into the indexed shell.
class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen({required this.state});

  final GoRouterState state;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);
    return Scaffold(
      backgroundColor: scheme.surface,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.compactMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.explore_off_outlined, size: 48, color: scheme.primary),
              const SizedBox(height: AppTokens.compactMargin),
              Text(
                l10n.pageNotFound,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTokens.radiusSm),
              Text(
                l10n.unmatchedPath(state.uri.path),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTokens.paneSpacer),
              FilledButton.icon(
                onPressed: () => GoRouter.of(context).go('/download'),
                icon: const Icon(Icons.home_outlined),
                label: Text(l10n.backToDownloads),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
