import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/download_repository.dart';
import 'package:snarf/features/download/data/download_task.dart';

void main() {
  test('saves and reloads tasks', () async {
    final directory = await Directory.systemTemp.createTemp('ytdlp-repo-');
    addTearDown(() => directory.delete(recursive: true));
    final repository = DownloadRepository(
      directoryFactory: () async => directory,
    );
    final task = DownloadTask(
      id: 'id-1',
      url: 'https://example.test/video',
      title: 'A video',
      formatId: 'best',
      status: DownloadStatus.completed,
      createdAt: DateTime.utc(2026, 11, 27),
      progress: 1,
      filePath: '/tmp/video.mp4',
    );

    await repository.save([task]);
    final loaded = await repository.load();

    expect(loaded, hasLength(1));
    expect(loaded.first.id, 'id-1');
    expect(loaded.first.status, DownloadStatus.completed);
    expect(loaded.first.filePath, '/tmp/video.mp4');
  });

  test('returns an empty list when the store is missing', () async {
    final directory = await Directory.systemTemp.createTemp('ytdlp-repo-');
    addTearDown(() => directory.delete(recursive: true));
    final repository = DownloadRepository(
      directoryFactory: () async => directory,
    );
    expect(await repository.load(), isEmpty);
  });
}
