import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../application/settings_controller.dart';
import 'app_settings.dart';

/// Removes stale `.part` files left behind by cancelled or interrupted
/// downloads. A marker file in the app support directory records the last run
/// so the cadence setting is respected without a background isolate.
class CleanupService {
  Future<void> runIfDue(AppSettings settings) async {
    final cadence = settings.behavior.cleanupCadence;
    if (cadence.isEmpty) return;
    final days = switch (cadence) {
      'daily' => 1,
      'weekly' => 7,
      'monthly' => 30,
      _ => 0,
    };
    if (days == 0) return;

    final support = await getApplicationSupportDirectory();
    final marker = File(p.join(support.path, 'last_cleanup.txt'));
    final now = DateTime.now();
    final cutoff = now.subtract(Duration(days: days));
    if (marker.existsSync()) {
      final last = DateTime.tryParse(marker.readAsStringSync().trim());
      if (last != null && last.isAfter(cutoff)) return;
    }

    final output = Directory(
      settings.outputDirectory.isEmpty
          ? defaultOutputDirectory()
          : settings.outputDirectory,
    );
    if (output.existsSync()) {
      for (final entity in output.listSync()) {
        if (entity is! File || p.extension(entity.path) != '.part') continue;
        try {
          if (entity.lastModifiedSync().isBefore(cutoff)) {
            await entity.delete();
          }
        } on Object {
          // A locked file is simply left for the next run.
        }
      }
    }
    await marker.writeAsString(now.toIso8601String());
  }
}
