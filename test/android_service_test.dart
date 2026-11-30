import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/direct_download_service.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';

void main() {
  test(
    'downloads a direct media URL and reports its final file path',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() async => server.close());
      server.listen((request) async {
        request.response.headers.contentType = ContentType('video', 'mp4');
        request.response.contentLength = 4;
        request.response.add([1, 2, 3, 4]);
        await request.response.close();
      });

      final directory = await Directory.systemTemp.createTemp('ytdlp-direct-');
      addTearDown(() => directory.delete(recursive: true));
      final service = DirectDownloadService();
      final uri = 'http://${server.address.host}:${server.port}/clip.mp4';

      final info = await service.inspect(uri, binaryPath: 'unused');
      expect(info.formats.single.id, 'direct');
      expect(info.formats.single.extension, 'mp4');
      expect(info.formats.single.fileSizeBytes, 4);

      final events = await service
          .download(
            DownloadRequest(
              taskId: 'direct-1',
              url: uri,
              formatId: 'direct',
              outputDirectory: directory.path,
              binaryPath: 'unused',
              title: info.title,
            ),
          )
          .toList();

      expect(events.last.isFinished, isTrue);
      final file = File(events.last.filePath!);
      expect(await file.readAsBytes(), [1, 2, 3, 4]);
    },
  );

  test('rejects a site URL that needs yt-dlp', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() async => server.close());
    server.listen((request) async {
      request.response.headers.contentType = ContentType.text;
      await request.response.close();
    });
    final service = DirectDownloadService();
    final uri = 'http://${server.address.host}:${server.port}/watch?v=1';
    expect(
      service.inspect(uri, binaryPath: 'unused'),
      throwsA(isA<SnarfException>()),
    );
  });
}
