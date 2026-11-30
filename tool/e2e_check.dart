// Manual end-to-end check of the bundled desktop binaries.
// Run: dart run tool/e2e_check.dart
// Set ARIA2C=1 to force the bundled aria2c external downloader.
// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final toolFile = File.fromUri(Platform.script).absolute;
  final binDir = '${toolFile.parent.parent.path}${Platform.pathSeparator}bin';
  final ytdlp = '$binDir${Platform.pathSeparator}yt-dlp';
  final ffmpeg = '$binDir${Platform.pathSeparator}ffmpeg';
  final aria2c = '$binDir${Platform.pathSeparator}aria2c';

  for (final binary in [ytdlp, ffmpeg, aria2c]) {
    if (!await File(binary).exists()) {
      throw StateError('Missing $binary. Run tool/setup_binaries.sh first.');
    }
  }
  final environment = Map<String, String>.from(Platform.environment);
  environment['PATH'] =
      '$binDir${Platform.pathSeparator}${environment['PATH'] ?? ''}';

  const url =
      'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4';
  print(
    'yt-dlp: ${(await Process.run(ytdlp, ['--version'])).stdout.toString().trim()}',
  );
  print(
    'ffmpeg: ${(await Process.run(ffmpeg, ['-version'])).stdout.toString().split('\n').first}',
  );
  print(
    'aria2c: ${(await Process.run(aria2c, ['--version'])).stdout.toString().split('\n').first}',
  );

  final inspect = await Process.run(ytdlp, [
    '--dump-single-json',
    '--no-playlist',
    '--no-warnings',
    '--',
    url,
  ], environment: environment);
  if (inspect.exitCode != 0) {
    throw StateError('Inspect failed: ${inspect.stderr}');
  }
  final info = jsonDecode(inspect.stdout as String) as Map<String, dynamic>;
  print('title: ${info['title']}');

  final directory = await Directory.systemTemp.createTemp('ytdlp-e2e-');
  final useAria2c = Platform.environment['ARIA2C'] == '1';
  final args = [
    '--no-playlist',
    '--newline',
    '--continue',
    '--progress',
    '--progress-template',
    'PROGRESS|%(progress.status)s|%(progress.downloaded_bytes)s|'
        '%(progress.total_bytes)s|%(progress.speed)s|%(progress.eta)s',
    '--print',
    'after_move:filepath',
    '--ffmpeg-location',
    ffmpeg,
    if (useAria2c) ...[
      '--downloader',
      'aria2c',
      '--downloader',
      'dash,m3u8:native',
      '--downloader-args',
      'aria2c:--console-log-level=error --show-console-readout=false '
          '--summary-interval=0',
    ],
    '--',
    url,
  ];

  try {
    final process = await Process.start(
      ytdlp,
      args,
      workingDirectory: directory.path,
      environment: environment,
    );
    final stderr = StringBuffer();
    process.stderr.transform(utf8.decoder).listen(stderr.writeln);
    String? outputPath;
    var lastProgress = '';
    await for (final line
        in process.stdout
            .transform(utf8.decoder)
            .transform(const LineSplitter())) {
      if (line.startsWith('PROGRESS|')) {
        lastProgress = line;
      } else if (line.trim().isNotEmpty && line.contains('/')) {
        outputPath = line.trim();
      }
    }
    final exitCode = await process.exitCode;
    if (exitCode != 0) {
      throw StateError('Download failed ($exitCode): $stderr');
    }
    if (outputPath == null || !await File(outputPath).exists()) {
      throw StateError('No output file was produced: $lastProgress');
    }
    final size = await File(outputPath).length();
    print('downloader: ${useAria2c ? 'aria2c' : 'native'}');
    print('finished: $outputPath ($size bytes)');
    print('E2E OK');
  } finally {
    await directory.delete(recursive: true);
  }
}
