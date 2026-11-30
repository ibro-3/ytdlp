import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

/// Validates untrusted URL input before it is handed to yt-dlp.
abstract final class UrlValidation {
  /// Returns a user-facing error message, or null when [input] is usable.
  ///
  /// [l10n] is optional so pure unit tests can call this without a widget
  /// tree; callers in the app should always pass the active locale.
  static String? validate(String? input, {AppLocalizations? l10n}) {
    final strings = l10n ?? lookupAppLocalizations(const Locale('en'));
    final url = input?.trim() ?? '';
    if (url.isEmpty) return strings.enterVideoUrl;
    if (url.contains(RegExp(r'[\r\n]'))) return strings.urlHasLineBreaks;
    // With `--` this is not exploitable, but rejecting it keeps malformed
    // input out of the engine entirely.
    if (url.startsWith('-')) return strings.urlStartsWithDash;
    final uri = Uri.tryParse(url);
    if (uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      return strings.urlMustBeHttp;
    }
    if (uri.host.isEmpty) return strings.urlMissingHost;
    return null;
  }

  /// Splits a pasted batch of links and/or search queries into individual
  /// non-empty lines. This is what makes multi-URL and .txt list imports work.
  static List<String> splitBatch(String input) => input
      .split(RegExp(r'\r?\n'))
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  /// True when [line] is not an http(s) URL and can be sent to yt-dlp's
  /// built-in search prefixes instead.
  static bool isSearchQuery(String line) => validate(line) != null;

  /// Converts a free-text query into a yt-dlp search URL. The result is still
  /// passed to yt-dlp after `--`, so a query can never be read as an option.
  static String searchUrl(
    String query, {
    String engine = 'youtube',
    int count = 10,
    bool byDate = false,
  }) {
    final prefix = switch (engine) {
      'youtubeMusic' => 'ytmusicsearch',
      'soundcloud' => 'scsearch',
      'bilibili' => 'bilisearch',
      _ => byDate ? 'ytsearchdate' : 'ytsearch',
    };
    return '$prefix${count.clamp(1, 50)}:$query';
  }

  /// Heuristic used to preselect the Video/Playlist switch in the UI. It is
  /// only a default — the user can always override it, so a false positive or
  /// negative never blocks a download.
  static bool looksLikePlaylist(String? input) {
    final url = (input ?? '').toLowerCase();
    if (url.isEmpty) return false;
    return url.contains('playlist?list=') ||
        url.contains('playlist/') ||
        url.contains('/channel/') ||
        url.contains('/c/') ||
        url.contains('/@') && !url.contains('/video/') ||
        url.contains('&list=') ||
        url.contains('?list=');
  }
}
