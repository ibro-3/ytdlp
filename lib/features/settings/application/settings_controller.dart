import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/providers.dart';
import '../../../core/platform.dart';
import '../../../l10n/app_localizations.dart';
import '../data/app_settings.dart';
import '../data/cookie_repository.dart';

/// Default download folder: ~/Videos on POSIX, ~/Videos on Windows too when
/// present, otherwise the user profile. (Design decision — not an M3 value.)
String defaultOutputDirectory() {
  final home =
      Platform.environment['HOME'] ??
      Platform.environment['USERPROFILE'] ??
      Directory.current.path;
  return '$home${Platform.pathSeparator}Videos';
}

final settingsProvider = NotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);

/// Localized strings for non-widget code (controllers, validation, services).
///
/// Falls back to English for platform locales the app does not ship yet.
final appLocalizationsProvider = Provider<AppLocalizations>((ref) {
  final settingsLocale = ref.watch(settingsProvider).appLocale;
  // Plain unit tests may run before a binding exists; English is the fallback
  // for both those and unsupported platform locales.
  Locale? platformLocale;
  try {
    platformLocale = WidgetsBinding.instance.platformDispatcher.locale;
  } on Object {
    // No binding yet (plain unit tests) — fall back to English below.
  }
  final locale = settingsLocale ?? platformLocale ?? const Locale('en');
  final supported = AppLocalizations.supportedLocales.any(
    (candidate) => candidate.languageCode == locale.languageCode,
  );
  return lookupAppLocalizations(supported ? locale : const Locale('en'));
});

class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    _load();
    return const AppSettings();
  }

  Future<void> _load() async {
    var loaded = await ref.read(settingsRepositoryProvider).load();
    if (AppPlatform.isAndroid && loaded.outputDirectory.isEmpty) {
      // Android scoped storage: use the app-specific external directory so
      // no storage permission is required.
      try {
        final external = await getExternalStorageDirectory();
        if (external != null) {
          loaded = loaded.copyWith(
            outputDirectory: '${external.path}${Platform.pathSeparator}Videos',
          );
        }
      } on Object {
        // Fall back to the sync default below.
      }
    }
    if (ref.mounted) state = loaded;
  }

  String get outputDirectory => state.outputDirectory.isEmpty
      ? defaultOutputDirectory()
      : state.outputDirectory;

  Future<void> update(AppSettings Function(AppSettings) change) async {
    state = change(state);
    await ref.read(settingsRepositoryProvider).save(state);
  }

  Future<void> setYtDlpPath(String path) =>
      update((settings) => settings.copyWith(ytDlpPath: path.trim()));

  Future<void> setFfmpegPath(String path) =>
      update((settings) => settings.copyWith(ffmpegPath: path.trim()));

  Future<void> setAria2cPath(String path) =>
      update((settings) => settings.copyWith(aria2cPath: path.trim()));

  Future<void> setUseAria2c(bool enabled) =>
      update((settings) => settings.copyWith(useAria2c: enabled));

  Future<void> setOutputDirectory(String path) =>
      update((settings) => settings.copyWith(outputDirectory: path.trim()));

  Future<void> setThemeMode(String mode) =>
      update((settings) => settings.copyWith(themeMode: mode));

  Future<void> setLocale(String locale) =>
      update((settings) => settings.copyWith(locale: locale));

  Future<void> setDynamicColor(bool enabled) =>
      update((settings) => settings.copyWith(dynamicColor: enabled));

  Future<void> setContrastLevel(String level) =>
      update((settings) => settings.copyWith(contrastLevel: level));

  /// Persisted pane resizing (M3, layout.md: remember the person's width).
  Future<void> setSupportingPaneWidth(double? width) =>
      update((settings) => settings.copyWith(supportingPaneWidth: width));

  Future<void> setSupportingPaneCollapsed(bool collapsed) => update(
    (settings) => settings.copyWith(supportingPaneCollapsed: collapsed),
  );

  Future<void> toggleSupportingPane() => update(
    (settings) => settings.copyWith(
      supportingPaneCollapsed: !settings.supportingPaneCollapsed,
    ),
  );

  /// `auto` follows the breakpoint; the other values override it.
  Future<void> setRailMode(String mode) =>
      update((settings) => settings.copyWith(railMode: mode));

  /// "My design decision (not in M3)": opt-in side-sheet format picker.
  Future<void> setSideSheetFormatPicker(bool enabled) =>
      update((settings) => settings.copyWith(sideSheetFormatPicker: enabled));

  /// Reads cookie profiles from disk (they can change outside the store).
  Future<List<CookieProfile>> reloadCookies(CookieRepository repo) async {
    final current = state.cookies;
    final existing = <CookieProfile>[];
    for (final profile in current) {
      if (await repo.read(profile) != null) existing.add(profile);
    }
    if (existing.length != current.length) {
      await update((s) => s.copyWith(cookies: existing));
    }
    return existing;
  }

  Future<void> activateCookie(
    CookieRepository repo,
    CookieProfile profile,
  ) async {
    final path = await repo.pathFor(profile);
    await update(
      (s) => s.copyWith(
        cookies: s.cookies
            .map((p) => p.id == profile.id ? profile : p)
            .toList(),
        network: s.network.copyWith(
          useCookies: true,
          cookiesPath: path,
          userAgent: profile.userAgent,
        ),
      ),
    );
  }

  Future<void> deleteCookie(
    CookieRepository repo,
    CookieProfile profile,
  ) async {
    await update(
      (s) => s.copyWith(
        cookies: s.cookies.where((p) => p.id != profile.id).toList(),
        network: s.network.cookiesPath.endsWith(profile.fileName)
            ? s.network.copyWith(cookiesPath: '', useCookies: false)
            : s.network,
      ),
    );
  }
}
