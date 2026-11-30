import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/binary_resolver.dart';

void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('ytdlp-resolver-');
  });

  tearDown(() async {
    await directory.delete(recursive: true);
  });

  Future<File> executable(String name) async {
    final file = File('${directory.path}${Platform.pathSeparator}$name');
    await file.writeAsString('#!/bin/sh\necho tool\n');
    Process.runSync('chmod', ['755', file.path]);
    return file;
  }

  group('resolveTool', () {
    test('prefers an explicit configured path', () async {
      final configured = await executable('configured');
      await executable('sibling');
      final result = await resolveTool(
        name: 'sibling',
        configuredPath: configured.path,
        siblingOf: '${directory.path}${Platform.pathSeparator}other',
      );
      expect(result, configured.path);
    });

    test('finds a tool next to the resolved yt-dlp binary', () async {
      final sibling = await executable('ffmpeg');
      final result = await resolveTool(
        name: 'ffmpeg',
        configuredPath: '',
        siblingOf: '${directory.path}${Platform.pathSeparator}yt-dlp',
      );
      expect(result, sibling.path);
    });

    test('ignores non-executable files', () async {
      final file = File('${directory.path}${Platform.pathSeparator}aria2c');
      await file.writeAsString('not executable');
      Process.runSync('chmod', ['644', file.path]);
      final result = await resolveTool(
        name: 'aria2c',
        configuredPath: file.path,
      );
      expect(result, isNot(file.path));
    });
  });
}
