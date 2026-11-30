import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/download_task.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/yt_dlp_args.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/backup_service.dart';

void main() {
  group('CommandTemplate serialization', () {
    test('round-trips through JSON', () {
      const template = CommandTemplate(
        id: '123',
        label: 'Subs',
        args: '--write-subs --sub-langs en',
        createdAt: 1000,
        updatedAt: 2000,
      );
      final json = template.toJson();
      final decoded = CommandTemplate.fromJson(json);
      expect(decoded, template);
    });

    test('AppSettings persists commandTemplates', () {
      const settings = AppSettings(
        commandTemplates: [
          CommandTemplate(
            id: '1',
            label: 'A',
            args: '--x',
            createdAt: 1,
            updatedAt: 1,
          ),
        ],
        navOrder: ['settings', 'download'],
        libraryLayout: 2,
        poTokenEnabled: true,
        poTokenPort: 8077,
        autoBackup: true,
      );
      final json = settings.toJson();
      final decoded = AppSettings.fromJson(json);
      expect(decoded.commandTemplates.length, 1);
      expect(decoded.commandTemplates.first.label, 'A');
      expect(decoded.navOrder, ['settings', 'download']);
      expect(decoded.libraryLayout, 2);
      expect(decoded.poTokenEnabled, true);
      expect(decoded.poTokenPort, 8077);
      expect(decoded.autoBackup, true);
    });
  });

  group('PlaylistInfo failed entries', () {
    test('parser captures null and URL-less entries', () {
      final raw = jsonEncode({
        'id': 'pl1',
        'title': 'Test playlist',
        'entries': [
          {'id': 'ok1', 'title': 'Good', 'url': 'https://example.test/1'},
          null,
          {'id': 'bad1', 'title': 'No URL', 'url': ''},
        ],
      });
      final info = YtdlpJsonParser.parsePlaylist(raw);
      expect(info.entries.length, 1);
      expect(info.entries.first.id, 'ok1');
      expect(info.failedEntries.length, 2);
      expect(info.failedEntries.first.id, 'failed_1');
      expect(info.failedEntries.last.id, 'bad1');
    });

    test('empty playlist has no failed entries', () {
      final raw = jsonEncode({'id': 'p', 'title': 'P', 'entries': []});
      final info = YtdlpJsonParser.parsePlaylist(raw);
      expect(info.failedEntries, isEmpty);
    });
  });

  group('YtdlpArgs Phase 1 + 5 features', () {
    DownloadRequest requestWithExtras({
      String extraArgs = '',
      int poTokenPort = 0,
    }) => DownloadRequest(
      taskId: 't',
      url: 'https://example.test/v',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
      extraArgs: extraArgs,
      poTokenPort: poTokenPort,
    );

    test('extra args are prepended before URL separator', () {
      final args = YtdlpArgs.download(
        requestWithExtras(extraArgs: '--rate-limit 1M --no-warnings'),
      );
      expect(args, contains('--rate-limit'));
      expect(args, contains('1M'));
      final sep = args.indexOf('--');
      expect(args.indexOf('--rate-limit'), lessThan(sep));
      expect(args.last, 'https://example.test/v');
    });

    test('PO token args are added when port is set', () {
      final args = YtdlpArgs.download(requestWithExtras(poTokenPort: 8077));
      expect(args, contains('--extractor-args'));
      expect(args, contains('youtube:po_token=http://localhost:8077/po'));
    });

    test('PO token args omitted when port is zero', () {
      final args = YtdlpArgs.download(requestWithExtras());
      expect(args, isNot(contains('--extractor-args')));
    });
  });

  group('BackupService', () {
    test('creates and reads a backup with schema version', () async {
      final dir = await Directory.systemTemp.createTemp('backup_test');
      addTearDown(() => dir.delete(recursive: true));
      final service = BackupService(directoryFactory: () => dir);
      const settings = AppSettings(outputDirectory: '/videos');
      final task = DownloadTask(
        id: 'task-1',
        url: 'https://example.test/v',
        title: 'Video',
        formatId: 'best',
        status: DownloadStatus.completed,
        createdAt: DateTime(2026, 1, 1),
      );
      final file = await service.createBackup(
        settings: settings,
        tasks: [task],
      );
      final payload = await service.readBackup(file);
      expect(payload.version, backupSchemaVersion);
      expect(payload.settings.outputDirectory, '/videos');
      expect(payload.tasks.length, 1);
      expect(payload.tasks.first.id, 'task-1');
    });

    test('weekly backup is skipped when a recent one exists', () async {
      final dir = await Directory.systemTemp.createTemp('backup_test2');
      addTearDown(() => dir.delete(recursive: true));
      final service = BackupService(directoryFactory: () => dir);
      const settings = AppSettings(autoBackup: true);
      await service.createWeeklyIfDue(settings: settings, tasks: []);
      final first = await service.listBackups();
      expect(first.length, 1);
      await service.createWeeklyIfDue(settings: settings, tasks: []);
      final second = await service.listBackups();
      expect(second.length, 1);
    });

    test('auto backup disabled creates nothing', () async {
      final dir = await Directory.systemTemp.createTemp('backup_test3');
      addTearDown(() => dir.delete(recursive: true));
      final service = BackupService(directoryFactory: () => dir);
      const settings = AppSettings(autoBackup: false);
      await service.createWeeklyIfDue(settings: settings, tasks: []);
      expect(await service.listBackups(), isEmpty);
    });
  });
}
