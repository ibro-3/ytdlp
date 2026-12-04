import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/shared/state_view.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));

  testWidgets('empty state renders title, message and one primary action', (
    tester,
  ) async {
    var tapped = 0;
    await pump(
      tester,
      StateView.empty(
        title: 'Nothing here',
        message: 'Add your first item.',
        actionLabel: 'Add',
        onAction: () => tapped++,
      ),
    );

    expect(find.text('Nothing here'), findsOneWidget);
    expect(find.text('Add your first item.'), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);

    await tester.tap(find.text('Add'));
    expect(tapped, 1);
  });

  testWidgets('error state uses the error role and a retry action', (
    tester,
  ) async {
    await pump(
      tester,
      StateView.error(
        title: 'Something went wrong',
        actionLabel: 'Retry',
        onAction: () {},
      ),
    );

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });

  testWidgets('semantics convey title and message together', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(tester, StateView.empty(title: 'Title', message: 'Supporting'));

    expect(find.bySemanticsLabel(RegExp(r'Title.*Supporting')), findsOneWidget);
    handle.dispose();
  });
}
