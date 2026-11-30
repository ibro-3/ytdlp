import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'app_settings.dart';

class SettingsRepository {
  SettingsRepository({Future<Directory> Function()? directoryFactory})
    : _directoryFactory = directoryFactory ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _directoryFactory;

  Future<File> _file() async {
    final directory = await _directoryFactory();
    return File('${directory.path}/settings.json');
  }

  Future<AppSettings> load() async {
    final file = await _file();
    if (!await file.exists()) return const AppSettings();
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map<String, dynamic>) {
        return AppSettings.fromJson(decoded);
      }
    } on Object {
      // Fall back to defaults.
    }
    return const AppSettings();
  }

  Future<void> save(AppSettings settings) async {
    final file = await _file();
    await file.parent.create(recursive: true);
    await file.writeAsString(jsonEncode(settings.toJson()), flush: true);
  }
}
