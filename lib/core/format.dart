import '../l10n/app_localizations.dart';

/// Locale-aware formatting shared by download, library and picker screens.
abstract final class AppFormat {
  /// Human-readable file size. yt-dlp reports bytes; units use binary
  /// multiples (1024), matching the previous hard-coded strings.
  static String bytes(int bytes, AppLocalizations l10n) {
    if (bytes < 1024 * 1024) {
      return l10n.bytesKB((bytes / 1024).round());
    }
    return l10n.bytesMB((bytes / (1024 * 1024)).toStringAsFixed(1));
  }

  /// yt-dlp's progress template reports bytes/second; other sites may emit
  /// strings such as "2.50MiB/s", which are passed through unchanged.
  static String speed(String speed, AppLocalizations l10n) {
    final bytesPerSecond = double.tryParse(speed);
    if (bytesPerSecond == null) return speed;
    if (bytesPerSecond >= 1024 * 1024) {
      return l10n.speedMB((bytesPerSecond / (1024 * 1024)).toStringAsFixed(1));
    }
    return l10n.speedKB((bytesPerSecond / 1024).round());
  }

  /// Compact duration such as "3m 05s".
  static String duration(double seconds, AppLocalizations l10n) {
    final total = seconds.round();
    return l10n.shortDuration(
      total ~/ 60,
      (total % 60).toString().padLeft(2, '0'),
    );
  }

  static String eta(int seconds, AppLocalizations l10n) =>
      l10n.secondsLeft(seconds);

  /// Short localized date. Month names come from ARB so no `intl` locale-data
  /// initialization is needed (and tests can pump any locale directly).
  static String date(DateTime date, AppLocalizations l10n) {
    final months = [
      l10n.monthJanuary,
      l10n.monthFebruary,
      l10n.monthMarch,
      l10n.monthApril,
      l10n.monthMay,
      l10n.monthJune,
      l10n.monthJuly,
      l10n.monthAugust,
      l10n.monthSeptember,
      l10n.monthOctober,
      l10n.monthNovember,
      l10n.monthDecember,
    ];
    return l10n.dateLabel(date.day, months[date.month - 1], date.year);
  }
}
