import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/android_snarf_service.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.ibro3.snarf/engine'),
          (call) async => switch (call.method) {
            'available' => false,
            _ => null,
          },
        );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.ibro3.snarf/engine'),
          null,
        );
  });

  test(
    'falls back to the direct downloader when the native engine is absent',
    () async {
      final service = AndroidSnarfService();

      expect(await service.resolveBinary(''), 'built-in direct downloader');
      await expectLater(
        service.inspect('https://example.test/watch?v=1', binaryPath: 'unused'),
        throwsA(isA<UnsupportedSiteException>()),
      );
    },
  );
}
