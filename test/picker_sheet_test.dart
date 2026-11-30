import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/theme/app_theme.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/presentation/widgets/format_picker.dart';
import 'package:snarf/features/download/presentation/widgets/playlist_picker.dart';

const _info = VideoInfo(
  id: 'video-1',
  title: 'A video',
  formats: [
    FormatOption(
      id: 'best',
      label: 'Best',
      extension: 'mp4',
      tier: 'best',
      hasVideo: true,
      hasAudio: true,
    ),
    FormatOption(
      id: '1080',
      label: '1080p',
      extension: 'mp4',
      tier: 'video',
      height: 1080,
      hasVideo: true,
      hasAudio: false,
    ),
    FormatOption(
      id: '140',
      label: 'Audio',
      extension: 'm4a',
      tier: 'audio',
      hasVideo: false,
      hasAudio: true,
    ),
  ],
);

const _playlist = PlaylistInfo(
  id: 'playlist-1',
  title: 'A playlist',
  entries: [
    PlaylistEntry(id: '1', title: 'First', url: 'https://example.test/1'),
    PlaylistEntry(id: '2', title: 'Second', url: 'https://example.test/2'),
  ],
);

Widget _harness() {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: Center(
            child: Builder(
              builder: (context) => Column(
                children: [
                  FilledButton(
                    onPressed: () => showFormatPicker(context, _info),
                    child: const Text('open formats'),
                  ),
                  FilledButton(
                    onPressed: () => showPlaylistPicker(context, _playlist),
                    child: const Text('open playlist'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/download/playlist',
        builder: (context, state) =>
            PlaylistPickerRoute(playlist: state.extra! as PlaylistInfo),
      ),
    ],
  );
  return MaterialApp.router(
    theme: AppTheme.build(
      brightness: Brightness.light,
      dynamicScheme: null,
      dynamicColor: false,
    ),
    routerConfig: router,
  );
}

void main() {
  testWidgets('format picker offers presets and the full format list', (
    tester,
  ) async {
    await tester.pumpWidget(_harness());
    await tester.tap(find.text('open formats'));
    await tester.pumpAndSettle();

    expect(find.text('Choose quality'), findsOneWidget);
    expect(find.text('Best quality'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Audio only'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Audio only'), findsOneWidget);

    await tester.tap(find.text('All formats'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('1080p'),
      -100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('1080p'), findsWidgets);
    expect(find.text('Use format'), findsOneWidget);
  });

  testWidgets('playlist picker supports multi-select', (tester) async {
    await tester.pumpWidget(_harness());
    await tester.tap(find.text('open playlist'));
    await tester.pumpAndSettle();

    expect(find.text('Download playlist'), findsOneWidget);
    expect(find.text('Add 2 to queue'), findsOneWidget);
    await tester.tap(find.text('Deselect all'));
    await tester.pumpAndSettle();
    expect(find.text('Add 0 to queue'), findsOneWidget);
    expect(find.text('Select all'), findsOneWidget);
  });
}
