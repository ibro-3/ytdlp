import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('focus returns to the invoker after a bottom sheet closes', (
    tester,
  ) async {
    final invoker = FocusNode(debugLabel: 'invoker');
    addTearDown(invoker.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                focusNode: invoker,
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  builder: (sheetContext) => SizedBox(
                    height: 200,
                    child: TextButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      child: const Text('close'),
                    ),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );

    // Focus the invoking control, then open the sheet.
    invoker.requestFocus();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus, invoker);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('close'), findsOneWidget);

    // Dismiss the sheet and let focus restoration settle.
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();

    expect(FocusManager.instance.primaryFocus, invoker);
  });

  testWidgets('focus returns after a general dialog (side sheet) closes', (
    tester,
  ) async {
    final invoker = FocusNode(debugLabel: 'invoker');
    addTearDown(invoker.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                focusNode: invoker,
                onPressed: () => showGeneralDialog<void>(
                  context: context,
                  pageBuilder: (dialogContext, a, b) => Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: SizedBox(
                      width: 400,
                      child: TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        child: const Text('close'),
                      ),
                    ),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );

    invoker.requestFocus();
    await tester.pump();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();

    expect(FocusManager.instance.primaryFocus, invoker);
  });
}
