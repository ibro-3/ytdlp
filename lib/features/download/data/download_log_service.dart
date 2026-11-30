import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Plain-text logs of raw yt-dlp output. A log is always written when a
/// download fails; opt-in globally for successful downloads too. Incognito
/// downloads are never logged.
class DownloadLogService {
  DownloadLogService({this.directoryFactory});

  final Future<Directory> Function()? directoryFactory;

  Future<Directory> _dir() async {
    final root = directoryFactory != null
        ? await directoryFactory!()
        : await getApplicationSupportDirectory();
    final dir = Directory(p.join(root.path, 'logs'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<File> write(String taskId, String contents) async {
    final dir = await _dir();
    final safe = taskId.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    final file = File(p.join(dir.path, '$safe.log'));
    await file.writeAsString(contents);
    return file;
  }

  Future<List<File>> list() async {
    final dir = await _dir();
    return dir
        .listSync()
        .whereType<File>()
        .where((f) => p.extension(f.path) == '.log')
        .toList()
      ..sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
  }

  Future<void> delete(File file) async {
    try {
      await file.delete();
    } on Object {
      // Already gone.
    }
  }
}
