import 'package:freezed_annotation/freezed_annotation.dart';

import 'download_config.dart';

part 'observe_source.freezed.dart';
part 'observe_source.g.dart';

/// A playlist/channel that is checked periodically for new uploads.
@freezed
abstract class ObserveSource with _$ObserveSource {
  const factory ObserveSource({
    required String id,
    required String url,
    required String name,
    @Default('hours') String unit,
    @Default(6) int interval,
    @Default('') String timeOfDay,
    @Default(<int>[]) List<int> weekdays,
    @Default(0) int dayOfMonth,
    DateTime? startsAt,
    DateTime? endsAt,
    @Default(0) int maxRuns,

    /// First run records the backlog instead of downloading it.
    @Default(true) bool getNewOnly,
    @Default(false) bool syncWithSource,
    @Default(false) bool retryMissing,
    @Default(false) bool paused,
    @Default(<String>[]) List<String> processedIds,
    DateTime? lastRun,
    DateTime? nextRun,
    @Default(0) int runCount,
    required DownloadConfig config,
    required int createdAt,
  }) = _ObserveSource;

  factory ObserveSource.fromJson(Map<String, Object?> json) =>
      _$ObserveSourceFromJson(json);
}

extension ObserveSourceX on ObserveSource {
  Duration get period => switch (unit) {
    'days' => Duration(days: interval < 1 ? 1 : interval),
    'weeks' => Duration(days: 7 * (interval < 1 ? 1 : interval)),
    'months' => Duration(days: 30 * (interval < 1 ? 1 : interval)),
    _ => Duration(hours: interval < 1 ? 1 : interval),
  };

  bool get expired => endsAt != null && DateTime.now().isAfter(endsAt!);

  bool get exhausted => maxRuns > 0 && runCount >= maxRuns;

  bool get due =>
      !paused &&
      !expired &&
      !exhausted &&
      (nextRun == null || !DateTime.now().isBefore(nextRun!));
}
