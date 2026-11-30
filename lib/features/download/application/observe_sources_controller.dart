import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers.dart';
import '../../settings/application/settings_controller.dart';
import '../data/download_config.dart';
import '../data/observe_source.dart';
import '../data/observe_source_repository.dart';
import '../data/video_info.dart';
import 'download_controller.dart';

final observeSourceRepositoryProvider = Provider<ObserveSourceRepository>(
  (ref) => ObserveSourceRepository(),
);

final observeSourcesProvider =
    NotifierProvider<ObserveSourcesController, List<ObserveSource>>(
      ObserveSourcesController.new,
    );

/// Periodically inspects sources and queues new entries. Timers are re-armed
/// on startup; a source that was due while the app was closed is checked
/// immediately on the next launch (Dart-only scheduling, no native alarms).
class ObserveSourcesController extends Notifier<List<ObserveSource>> {
  final Map<String, Timer> _timers = <String, Timer>{};
  late final Future<void> _loading;

  @override
  List<ObserveSource> build() {
    _loading = _load();
    ref.onDispose(() {
      for (final timer in _timers.values) {
        timer.cancel();
      }
      _timers.clear();
    });
    return const <ObserveSource>[];
  }

  Future<void> _load() async {
    final sources = await ref.read(observeSourceRepositoryProvider).load();
    if (!ref.mounted) return;
    state = sources;
    for (final source in sources) {
      _arm(source);
    }
  }

  void _arm(ObserveSource source) {
    _timers[source.id]?.cancel();
    if (source.paused || source.expired || source.exhausted) return;
    final delay = source.nextRun == null
        ? const Duration(seconds: 2)
        : source.nextRun!.difference(DateTime.now());
    _timers[source.id] = Timer(
      delay < Duration.zero ? Duration.zero : delay,
      () => check(source.id),
    );
  }

  Future<void> _save() => ref.read(observeSourceRepositoryProvider).save(state);

  void _patch(String id, ObserveSource Function(ObserveSource) change) {
    state = state.map((s) => s.id == id ? change(s) : s).toList();
    unawaited(_save());
  }

  Future<ObserveSource> create({
    required String url,
    required String name,
    required DownloadConfig config,
    String unit = 'hours',
    int interval = 6,
    String timeOfDay = '',
    List<int> weekdays = const <int>[],
    int dayOfMonth = 0,
    DateTime? startsAt,
    DateTime? endsAt,
    int maxRuns = 0,
    bool getNewOnly = true,
    bool syncWithSource = false,
    bool retryMissing = false,
  }) async {
    await _loading;
    final source = ObserveSource(
      id: const Uuid().v4(),
      url: url.trim(),
      name: name.trim().isEmpty ? url.trim() : name.trim(),
      unit: unit,
      interval: interval,
      timeOfDay: timeOfDay,
      weekdays: weekdays,
      dayOfMonth: dayOfMonth,
      startsAt: startsAt,
      endsAt: endsAt,
      maxRuns: maxRuns,
      getNewOnly: getNewOnly,
      syncWithSource: syncWithSource,
      retryMissing: retryMissing,
      config: config,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      nextRun: DateTime.now().add(Duration(seconds: 2)),
    );
    state = [...state, source];
    await _save();
    _arm(source);
    return source;
  }

  Future<void> update(ObserveSource source) async {
    _patch(source.id, (_) => source);
    _arm(source);
  }

  Future<void> delete(String id) async {
    _timers.remove(id)?.cancel();
    state = state.where((s) => s.id != id).toList();
    await _save();
  }

  /// Replaces all sources from a restored backup and re-arms their timers.
  Future<void> restoreAll(Iterable<ObserveSource> sources) async {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    await _loading;
    state = sources.toList();
    await _save();
    for (final source in state) {
      _arm(source);
    }
  }

  Future<void> setPaused(String id, bool paused) async {
    final source = state.where((s) => s.id == id).firstOrNull;
    if (source == null) return;
    final updated = source.copyWith(
      paused: paused,
      nextRun: paused ? null : DateTime.now().add(const Duration(seconds: 2)),
    );
    _patch(id, (_) => updated);
    if (paused) {
      _timers.remove(id)?.cancel();
    } else {
      _arm(updated);
    }
  }

  Future<void> rescan(String id) async {
    _patch(id, (s) => s.copyWith(processedIds: const <String>[]));
    await check(id);
  }

  Future<void> skipBacklog(String id) async {
    final source = state.where((s) => s.id == id).firstOrNull;
    if (source == null) return;
    final entries = await _inspect(source);
    _patch(
      id,
      (s) => s.copyWith(
        processedIds: {...s.processedIds, ...entries.map((e) => e.id)}.toList(),
      ),
    );
  }

  Future<List<PlaylistEntry>> _inspect(ObserveSource source) async {
    final binary = await ref
        .read(snarfServiceProvider)
        .resolveBinary(ref.read(settingsProvider).ytDlpPath);
    if (binary == null) return const <PlaylistEntry>[];
    final info = await ref
        .read(snarfServiceProvider)
        .inspectPlaylistWithConfig(
          source.url,
          binaryPath: binary,
          config: source.config,
        );
    return info.entries;
  }

  Future<void> check(String id) async {
    final source = state.where((s) => s.id == id).firstOrNull;
    if (source == null || !ref.mounted || source.paused) return;
    final now = DateTime.now();
    if (source.weekdays.isNotEmpty && !source.weekdays.contains(now.weekday)) {
      _scheduleNext(source, now);
      return;
    }
    if (source.dayOfMonth > 0 && now.day != source.dayOfMonth) {
      _scheduleNext(source, now);
      return;
    }
    List<PlaylistEntry> entries;
    try {
      entries = await _inspect(source);
    } on Object {
      entries = const <PlaylistEntry>[];
    }
    if (!ref.mounted) return;
    final known = source.processedIds.toSet();
    final fresh = entries.where((e) => !known.contains(e.id)).toList();
    // First run with "new uploads only" records the backlog silently.
    final firstRun = source.runCount == 0 && source.getNewOnly;
    if (!firstRun && fresh.isNotEmpty) {
      final format = source.config.formatId.isEmpty
          ? 'bestvideo+bestaudio/best'
          : source.config.formatId;
      await ref
          .read(downloadControllerProvider.notifier)
          .startBatch(
            playlist: PlaylistInfo(
              id: source.id,
              title: source.name,
              entries: fresh,
            ),
            entries: fresh,
            format: _formatFor(format),
          );
    }
    _patch(
      id,
      (s) => s.copyWith(
        processedIds: {...known, ...entries.map((e) => e.id)}.toList(),
        lastRun: now,
        runCount: s.runCount + 1,
      ),
    );
    final updated = state.where((s) => s.id == id).firstOrNull ?? source;
    _scheduleNext(updated, now);
  }

  void _scheduleNext(ObserveSource source, DateTime from) {
    var next = from.add(source.period);
    if (source.timeOfDay.isNotEmpty) {
      final parts = source.timeOfDay.split(':');
      final hour = int.tryParse(parts.firstOrNull ?? '') ?? 0;
      final minute = int.tryParse(parts.skip(1).firstOrNull ?? '') ?? 0;
      next = DateTime(from.year, from.month, from.day, hour, minute);
      if (!next.isAfter(from)) next = next.add(source.period);
    }
    if (source.endsAt != null && next.isAfter(source.endsAt!)) {
      _timers.remove(source.id)?.cancel();
      return;
    }
    _patch(source.id, (s) => s.copyWith(nextRun: next));
    _arm(
      state.where((s) => s.id == source.id).firstOrNull ??
          source.copyWith(nextRun: next),
    );
  }

  FormatOption _formatFor(String id) =>
      FormatOption(id: id, label: id, extension: 'mp4', tier: 'video');
}
