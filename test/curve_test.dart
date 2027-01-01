import 'package:flutter/widgets.dart';
import 'package:flutter_animated_curve/flutter_animated_curve.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('rejects non-finite samples', () {
    expect(() => AnimatedSparkline(samples: [double.nan], label: 'x'),
        throwsArgumentError);
  });

  testWidgets('empty input paints nothing', (tester) async {
    await tester.pumpWidget(Center(child: AnimatedSparkline(samples: [], label: 'x')));
    expect(find.byType(CustomPaint), findsNothing);
  });

  testWidgets('one point and clipped values render with a label', (tester) async {
    for (final data in [<double>[0.3], <double>[-1, 0.4, 2]]) {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: AnimatedSparkline(
          samples: data, markers: {0, 12}, label: 'Trend',
        )),
      ));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Trend'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
