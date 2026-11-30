import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../download/data/download_task.dart';
import '../../download/data/observe_source.dart';
import 'app_settings.dart';

/// Backup file schema version.
const int backupSchemaVersion = 2;

/// Payload serialized to a backup file.
class BackupPayload {
  const BackupPayload({
    required this.version,
    required this.settings,
    required this.tasks,
    required this.createdAt,
    this.sources = const <ObserveSource>[],
    this.searchHistory = const <String>[],
  });

  final int version;
  final AppSettings settings;
  final List<DownloadTask> tasks;
  final DateTime createdAt;
  final List<ObserveSource> sources;
  final List<String> searchHistory;

  Map<String, Object?> toJson() => {
    'version': version,
    'settings': settings.toJson(),
    'tasks': tasks.map((t) => t.toJson()).toList(),
    'sources': sources.map((s) => s.toJson()).toList(),
    'searchHistory': searchHistory,
    'createdAt': createdAt.toIso8601String(),
  };

  factory BackupPayload.fromJson(Map<String, Object?> json) {
    final tasksRaw = json['tasks'] as List<dynamic>? ?? [];
    final sourcesRaw = json['sources'] as List<dynamic>? ?? [];
    final historyRaw = json['searchHistory'] as List<dynamic>? ?? [];
    return BackupPayload(
      version: (json['version'] as num?)?.toInt() ?? 0,
      settings: AppSettings.fromJson(
        (json['settings'] as Map?)?.cast<String, Object?>() ?? {},
      ),
      tasks: tasksRaw
          .map((e) => DownloadTask.fromJson(e as Map<String, Object?>))
          .toList(),
      sources: sourcesRaw
          .whereType<Map<String, Object?>>()
          .map(ObserveSource.fromJson)
          .toList(),
      searchHistory: historyRaw.whereType<String>().toList(),
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

/// Service for creating and restoring backup files in the app support dir.
/// "My design decision (not in M3)": backups live in `backups/` under the
/// app support directory; no OS file picker is needed on either platform.
class BackupService {
  BackupService({this.directoryFactory});

  final Directory Function()? directoryFactory;

  Future<Directory> _backupsDir() async {
    final dir = directoryFactory != null
        ? directoryFactory!()
        : await getApplicationSupportDirectory();
    final backups = Directory(p.join(dir.path, 'backups'));
    if (!await backups.exists()) await backups.create(recursive: true);
    return backups;
  }

  /// Creates a backup and returns the created file.
  Future<File> createBackup({
    required AppSettings settings,
    required List<DownloadTask> tasks,
    List<ObserveSource> sources = const <ObserveSource>[],
    List<String> searchHistory = const <String>[],
  }) async {
    final backups = await _backupsDir();
    final now = DateTime.now();
    final name =
        'snarf-backup-'
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}'
        '-${now.millisecondsSinceEpoch}.json';
    final file = File(p.join(backups.path, name));
    final payload = BackupPayload(
      version: backupSchemaVersion,
      settings: settings,
      tasks: tasks,
      sources: sources,
      searchHistory: searchHistory,
      createdAt: now,
    );
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload.toJson()),
    );
    return file;
  }

  /// Creates a backup if automatic backups are enabled and none exists from
  /// the last 7 days. Called once at app startup.
  /// "My design decision (not in M3)": a weekly cadence matches the setting's
  /// description without requiring a background isolate or periodic timer.
  Future<void> createWeeklyIfDue({
    required AppSettings settings,
    required List<DownloadTask> tasks,
    List<ObserveSource> sources = const <ObserveSource>[],
    List<String> searchHistory = const <String>[],
  }) async {
    if (!settings.autoBackup) return;
    final backups = await listBackups();
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    if (backups.isNotEmpty &&
        backups.first.lastModifiedSync().isAfter(cutoff)) {
      return;
    }
    await createBackup(
      settings: settings,
      tasks: tasks,
      sources: sources,
      searchHistory: searchHistory,
    );
  }

  /// Stores pasted backup JSON as a file so the existing restore path can be
  /// reused for clipboard imports.
  Future<File> importText(String content) async {
    final backups = await _backupsDir();
    final file = File(
      p.join(
        backups.path,
        'snarf-import-${DateTime.now().millisecondsSinceEpoch}.json',
      ),
    );
    await file.writeAsString(content);
    return file;
  }

  /// Lists available backup files, newest first.
  Future<List<File>> listBackups() async {
    final backups = await _backupsDir();
    final files = backups
        .listSync()
        .whereType<File>()
        .where((f) => p.extension(f.path) == '.json')
        .toList();
    files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files;
  }

  /// Reads and parses a backup file. Throws [FormatException] if the schema
  /// version is incompatible.
  Future<BackupPayload> readBackup(File file) async {
    final raw = await file.readAsString();
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('Invalid backup file');
    }
    final payload = BackupPayload.fromJson(decoded);
    if (payload.version < 1 || payload.version > backupSchemaVersion) {
      throw FormatException('Incompatible backup version: ${payload.version}');
    }
    return payload;
  }
}
