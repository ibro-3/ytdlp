import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/providers.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/presentation/widgets/download_card.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/settings_repository.dart';

class _SettingsRepo extends SettingsRepository {
  _SettingsRepo() : super(directoryFactory: () async => Directory.systemTemp);

  @override
  Future<AppSettings> load() async => const AppSettings();

  @override
  Future<void> save(AppSettings settings) async {}
}

const _info = VideoInfo(id: 'video-1', title: 'Example video', formats: []);

void main() {
  testWidgets('download card offers all three download types', (tester) async {
    final container = ProviderContainer(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(_SettingsRepo()),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: Scaffold(
            body: DownloadCardSheet(
              info: _info,
              initial: DownloadConfig(
                processing: ProcessingSettings(),
                network: NetworkSettings(),
              ),
              initialFormat: FormatOption(
                id: 'best',
                label: 'Best',
                extension: 'mp4',
                tier: 'best',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Example video'), findsOneWidget);
    expect(find.text('Audio'), findsOneWidget);
    expect(find.text('Video'), findsOneWidget);
    expect(find.text('Command'), findsOneWidget);
    expect(find.text('Embed metadata'), findsOneWidget);
    await tester.tap(find.text('Command'));
    await tester.pumpAndSettle();
    expect(find.text('Command templates'), findsOneWidget);
  });
}
