import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'download_task.dart';

/// JSON-file store for the download list.
///
/// Replaceable in tests by passing [directoryFactory], and swappable for a
/// database later without changing the controller.
class DownloadRepository {
  DownloadRepository({Future<Directory> Function()? directoryFactory})
    : _directoryFactory = directoryFactory ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _directoryFactory;

  Future<File> _file() async {
    final directory = await _directoryFactory();
    return File('${directory.path}/downloads.json');
  }

  Future<List<DownloadTask>> load() async {
    final file = await _file();
    if (!await file.exists()) return <DownloadTask>[];
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! List) return <DownloadTask>[];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(DownloadTask.fromJson)
          .toList();
    } on Object {
      // A corrupted store should not prevent the app from starting.
      return <DownloadTask>[];
    }
  }

  Future<void> save(List<DownloadTask> tasks) async {
    final file = await _file();
    await file.parent.create(recursive: true);
    await file.writeAsString(
      jsonEncode(tasks.map((task) => task.toJson()).toList()),
      flush: true,
    );
  }
}
