import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/progress_parser.dart';

void main() {
  group('parseProgressLine', () {
    test('parses a downloading event', () {
      final event = parseProgressLine(
        'PROGRESS|downloading|5000000|10000000|2.50MiB/s|12',
        'task-1',
      );
      expect(event, isNotNull);
      expect(event!.taskId, 'task-1');
      expect(event.progress, 0.5);
      expect(event.bytesDownloaded, 5000000);
      expect(event.totalBytes, 10000000);
      expect(event.speedText, '2.50MiB/s');
      expect(event.etaSeconds, 12);
      expect(event.isFinished, false);
    });

    test('handles unknown total bytes as indeterminate', () {
      final event = parseProgressLine(
        'PROGRESS|downloading|1000|None|None|None',
        'task-2',
      );
      expect(event!.progress, 0.0);
      expect(event.totalBytes, isNull);
      expect(event.speedText, isNull);
      expect(event.etaSeconds, isNull);
    });

    test('ignores non-progress lines', () {
      expect(parseProgressLine('/home/user/Videos/test.mp4', 'task-3'), isNull);
      expect(parseProgressLine('PROGRESS|bad', 'task-3'), isNull);
    });

    test('recognises the finished event', () {
      final event = parseProgressLine(
        'PROGRESS|finished|100|100|None|0',
        'task-4',
      );
      expect(event!.isFinished, true);
      expect(event.progress, 1.0);
    });
  });
}
