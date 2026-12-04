import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/deep_link.dart';
import 'core/providers.dart';
import 'core/router.dart';
import 'shared/share_card.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/application/settings_controller.dart';
import 'features/settings/data/app_settings.dart';
import 'l10n/app_localizations.dart';

class SnarfApp extends ConsumerWidget {
  const SnarfApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);
    // Warm start: a shared URL arrives while the app is already running.
    ref.listen(incomingLinkProvider, (previous, next) {
      final url = switch (next) {
        AsyncData(:final value) => value,
        _ => null,
      };
      if (url != null) {
        final context = rootNavigatorKey.currentContext;
        if (context != null) {
          // "My design decision (not in M3)": share intents show a compact
          // card above the current screen instead of navigating away.
          unawaited(showShareCard(context, ref, url));
        } else {
          router.go(downloadRouteFor(url));
        }
      }
    });

    // App-level shortcuts for desktop keyboard parity.
    // These fire even when focus is in a text field (unlike AppShell's
    // CallbackShortcuts which are shadowed by the Navigator).
    // Ctrl+N = focus URL field (start a new download).
    // Ctrl+L = focus library search (L for Library).
    final appShortcuts = <ShortcutActivator, Intent>{
      const SingleActivator(LogicalKeyboardKey.keyN, control: true):
          const _FocusUrlIntent(),
      const SingleActivator(LogicalKeyboardKey.keyN, meta: true):
          const _FocusUrlIntent(),
      const SingleActivator(LogicalKeyboardKey.keyL, control: true):
          const _FocusLibrarySearchIntent(),
      const SingleActivator(LogicalKeyboardKey.keyL, meta: true):
          const _FocusLibrarySearchIntent(),
    };

    final appActions = <Type, Action<Intent>>{
      _FocusUrlIntent: _FocusUrlAction(ref),
      _FocusLibrarySearchIntent: _FocusLibrarySearchAction(ref),
    };

    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        return MaterialApp.router(
          title: lookupAppLocalizations(
            settings.appLocale ?? const Locale('en'),
          ).appTitle,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            cupertino_ui.GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: settings.appLocale,
          theme: AppTheme.build(
            brightness: Brightness.light,
            dynamicScheme: lightDynamic,
            dynamicColor: settings.dynamicColor,
            contrastLevel: _contrastLevel(settings.contrastLevel),
          ),
          darkTheme: AppTheme.build(
            brightness: Brightness.dark,
            dynamicScheme: darkDynamic,
            dynamicColor: settings.dynamicColor,
            contrastLevel: _contrastLevel(settings.contrastLevel),
          ),
          themeMode: settings.themeModeEnum,
          routerConfig: router,
          shortcuts: appShortcuts,
          actions: appActions,
        );
      },
    );
  }
}

/// Intent to request focus on the URL field (Download screen).
class _FocusUrlIntent extends Intent {
  const _FocusUrlIntent();
}

/// Intent to request focus on the library search field (Library screen).
class _FocusLibrarySearchIntent extends Intent {
  const _FocusLibrarySearchIntent();
}

/// Action that focuses the URL field via the provider.
class _FocusUrlAction extends Action<_FocusUrlIntent> {
  _FocusUrlAction(this._ref);

  final WidgetRef _ref;

  @override
  Object? invoke(_FocusUrlIntent intent) {
    final router = _ref.read(routerProvider);
    final node = _ref.read(urlFieldFocusProvider);
    if (router.state.uri.path != '/download') {
      // A focus request from another branch would silently fail because the
      // field is not mounted yet: switch branch, then focus on the next frame.
      router.go('/download');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!node.hasFocus) node.requestFocus();
      });
      return null;
    }
    if (!node.hasFocus) node.requestFocus();
    return null;
  }
}

/// Action that focuses the library search field via the provider.
class _FocusLibrarySearchAction extends Action<_FocusLibrarySearchIntent> {
  _FocusLibrarySearchAction(this._ref);

  final WidgetRef _ref;

  @override
  Object? invoke(_FocusLibrarySearchIntent intent) {
    final router = _ref.read(routerProvider);
    final node = _ref.read(librarySearchFocusProvider);
    if (router.state.uri.path != '/library') {
      router.go('/library');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!node.hasFocus) node.requestFocus();
      });
      return null;
    }
    if (!node.hasFocus) node.requestFocus();
    return null;
  }
}

double _contrastLevel(String level) => switch (level) {
  'medium' => ContrastLevel.medium,
  'high' => ContrastLevel.high,
  _ => ContrastLevel.standard,
};
