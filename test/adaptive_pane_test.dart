import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/theme/app_tokens.dart';
import 'package:snarf/shared/pane_drag_handle.dart';

void main() {
  test('pane width snaps to the breakpoint default or the widest fit', () {
    expect(
      AppTokens.snapPaneWidth(width: 380, defaultWidth: 360, maxWidth: 500),
      360,
    );
    expect(
      AppTokens.snapPaneWidth(width: 460, defaultWidth: 360, maxWidth: 500),
      500,
    );
  });

  test('pane width snaps within a narrow window', () {
    expect(
      AppTokens.snapPaneWidth(width: 100, defaultWidth: 360, maxWidth: 300),
      300,
    );
  });

  testWidgets('drag handle exposes a semantic label and toggles on tap', (
    tester,
  ) async {
    var toggled = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PaneDragHandle(
            paneWidth: 360,
            minWidth: AppTokens.paneMinWidth,
            maxWidth: 500,
            label: 'Resize',
            widthLabel: '360 pixels',
            onWidthChanged: (_) {},
            onResizeEnd: () {},
            onToggle: () => toggled = true,
          ),
        ),
      ),
    );

    expect(find.bySemanticsLabel('Resize'), findsOneWidget);
    await tester.tap(find.byType(PaneDragHandle));
    expect(toggled, isTrue);
  });
}
