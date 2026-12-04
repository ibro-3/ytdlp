import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/shared/speed_sparkline.dart';

void main() {
  Future<void> pump(WidgetTester tester, List<double> samples) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 200, child: SpeedSparkline(samples: samples)),
          ),
        ),
      );

  testWidgets('renders nothing with fewer than two samples', (tester) async {
    await pump(tester, const [1.0]);
    expect(_sparkCustomPaint(), findsNothing);

    await pump(tester, const <double>[]);
    expect(_sparkCustomPaint(), findsNothing);
  });

  testWidgets('renders a painter with two or more samples', (tester) async {
    await pump(tester, const [1.0, 5.0, 2.0, 9.0]);
    expect(_sparkCustomPaint(), findsOneWidget);
  });

  testWidgets('exposes a textual semantics alternative', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(tester, const [100.0, 300.0, 200.0]);
    expect(find.bySemanticsLabel(RegExp(r'Speed trend')), findsOneWidget);
    handle.dispose();
  });
}

Finder _sparkCustomPaint() => find.descendant(
  of: find.byType(SpeedSparkline),
  matching: find.byType(CustomPaint),
);
