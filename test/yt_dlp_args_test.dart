import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/yt_dlp_args.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';

void main() {
  test('inspect puts -- before the untrusted URL', () {
    final args = YtdlpArgs.inspect('--list-formats');
    expect(args, contains('--'));
    expect(args.last, '--list-formats');
    expect(args.indexOf('--'), args.length - 2);
  });

  test('download keeps flags separate from the URL and forces progress', () {
    const request = DownloadRequest(
      taskId: 'task-1',
      url: '-dangerous',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
    );
    final args = YtdlpArgs.download(request);

    expect(args, contains('--progress'));
    expect(args, contains('--continue'));
    expect(args, containsAll(['-f', 'best']));
    expect(args.last, '-dangerous');
    expect(args.indexOf('--'), args.length - 2);
  });

  test('ffmpeg is passed only when configured', () {
    const plain = DownloadRequest(
      taskId: 'a',
      url: 'https://example.test/v',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
    );
    const withFfmpeg = DownloadRequest(
      taskId: 'a',
      url: 'https://example.test/v',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
      ffmpegPath: '/opt/ffmpeg',
    );
    expect(YtdlpArgs.download(plain), isNot(contains('--ffmpeg-location')));
    expect(YtdlpArgs.download(withFfmpeg), contains('/opt/ffmpeg'));
  });

  test(
    'aria2c is opt-in and keeps fragmented formats on the native engine',
    () {
      const request = DownloadRequest(
        taskId: 'a',
        url: 'https://example.test/v',
        formatId: 'best',
        outputDirectory: '/tmp',
        binaryPath: '/bin/yt-dlp',
      );
      const withAria2c = DownloadRequest(
        taskId: 'a',
        url: 'https://example.test/v',
        formatId: 'best',
        outputDirectory: '/tmp',
        binaryPath: '/bin/yt-dlp',
        aria2cPath: '/opt/aria2c',
        useAria2c: true,
      );

      final plainArgs = YtdlpArgs.download(request);
      expect(plainArgs, isNot(contains('--downloader')));

      final args = YtdlpArgs.download(withAria2c);
      expect(args, contains('--downloader'));
      expect(args, contains('aria2c'));
      expect(args, contains('dash,m3u8:native'));
      expect(
        args,
        contains(
          'aria2c:--console-log-level=error --show-console-readout=false '
          '--summary-interval=0',
        ),
      );
      // The URL must still be the final argument after `--`.
      expect(args.indexOf('--'), args.length - 2);
      expect(args.last, 'https://example.test/v');
    },
  );

  test('a resolved aria2c path alone is not enough to enable it', () {
    const request = DownloadRequest(
      taskId: 'a',
      url: 'https://example.test/v',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
      aria2cPath: '/opt/aria2c',
    );
    expect(YtdlpArgs.download(request), isNot(contains('--downloader')));
  });
}
