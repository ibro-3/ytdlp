import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// JSON-file store for the search history.
///
/// Replaceable in tests by passing [directoryFactory].
class SearchHistoryRepository {
  SearchHistoryRepository({Future<Directory> Function()? directoryFactory})
    : _directoryFactory = directoryFactory ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _directoryFactory;

  Future<File> _file() async {
    final directory = await _directoryFactory();
    return File('${directory.path}/search_history.json');
  }

  Future<List<String>> load() async {
    final file = await _file();
    if (!await file.exists()) return <String>[];
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! List) return <String>[];
      return decoded.whereType<String>().toList();
    } on Object {
      return <String>[];
    }
  }

  Future<void> save(List<String> history) async {
    final file = await _file();
    await file.parent.create(recursive: true);
    await file.writeAsString(jsonEncode(history), flush: true);
  }
}
