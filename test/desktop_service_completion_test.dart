import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/desktop_yt_dlp_service.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';

void main() {
  test('emits a final event with the printed filepath', () async {
    if (Platform.isWindows) return; // test helper is a shell script
    final directory = await Directory.systemTemp.createTemp('ytdlp-svc-');
    addTearDown(() => directory.delete(recursive: true));
    final script = File('${directory.path}/fake-yt-dlp');
    await script.writeAsString('''
#!/bin/sh
echo "PROGRESS|downloading|500|1000|100|1"
echo "PROGRESS|finished|1000|1000|NA|NA"
echo "/tmp/fake-video.mp4"
''');
    final chmod = Process.runSync('chmod', ['+x', script.path]);
    expect(chmod.exitCode, 0);

    final service = DesktopSnarfService();
    final events = await service
        .download(
          DownloadRequest(
            taskId: 't-1',
            url: 'https://example.test/v',
            formatId: 'best',
            outputDirectory: directory.path,
            binaryPath: script.path,
          ),
        )
        .toList();

    expect(events, isNotEmpty);
    expect(events.last.isFinished, isTrue);
    expect(events.last.filePath, '/tmp/fake-video.mp4');
  });
}
