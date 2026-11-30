import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'observe_source.dart';

/// JSON store for observed sources. Lives next to the queue and settings in
/// the app support directory and is included in backups.
class ObserveSourceRepository {
  ObserveSourceRepository({this.directoryFactory});

  final Future<Directory> Function()? directoryFactory;

  Future<File> _file() async {
    final root = directoryFactory != null
        ? await directoryFactory!()
        : await getApplicationSupportDirectory();
    return File(p.join(root.path, 'observe_sources.json'));
  }

  Future<List<ObserveSource>> load() async {
    try {
      final raw = await (await _file()).readAsString();
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const <ObserveSource>[];
      return decoded
          .whereType<Map<String, Object?>>()
          .map((e) => ObserveSource.fromJson(e))
          .toList();
    } on Object {
      return const <ObserveSource>[];
    }
  }

  Future<void> save(List<ObserveSource> sources) async {
    await (await _file()).writeAsString(
      jsonEncode(sources.map((s) => s.toJson()).toList()),
    );
  }
}
