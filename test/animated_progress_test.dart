import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:el_moasser_app/core/theming/widgets/animated_progress.dart';

void main() {
  testWidgets('linear bar starts at zero and reaches the value', (t) async {
    await t.pumpWidget(const MaterialApp(
      home: AnimatedLinearProgress(value: 0.8, color: Colors.blue),
    ));

    // First frame: empty, not already at 0.8.
    var bar = t.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator));
    expect(bar.value, 0.0);

    // Mid-flight it is somewhere in between.
    await t.pump(const Duration(milliseconds: 400));
    bar = t.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator));
    expect(bar.value, greaterThan(0.0));
    expect(bar.value, lessThan(0.8));

    await t.pumpAndSettle();
    bar = t.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator));
    expect(bar.value, closeTo(0.8, 0.001));
  });

  testWidgets('circular ring sweeps up from zero', (t) async {
    await t.pumpWidget(const MaterialApp(
      home: AnimatedCircularProgress(value: 0.5, color: Colors.blue),
    ));
    expect(
      t.widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator)).value,
      0.0,
    );
    await t.pumpAndSettle();
    expect(
      t.widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator)).value,
      closeTo(0.5, 0.001),
    );
  });

  testWidgets('counter tallies up to the final number', (t) async {
    await t.pumpWidget(MaterialApp(
      home: AnimatedCounter(
        value: 42,
        builder: (_, v) => Text('$v', textDirection: TextDirection.ltr),
      ),
    ));
    expect(find.text('0'), findsOneWidget);

    await t.pumpAndSettle();
    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('value change animates from current, not back to zero', (t) async {
    Widget build(double v) => MaterialApp(
          home: AnimatedLinearProgress(value: v, color: Colors.blue),
        );

    await t.pumpWidget(build(0.4));
    await t.pumpAndSettle();

    // Update to a new value; the very next frame must not snap to empty.
    await t.pumpWidget(build(0.9));
    await t.pump();
    final bar = t.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator));
    expect(bar.value, greaterThan(0.3), reason: 'should glide from 0.4');

    await t.pumpAndSettle();
    expect(
      t.widget<LinearProgressIndicator>(
          find.byType(LinearProgressIndicator)).value,
      closeTo(0.9, 0.001),
    );
  });

  testWidgets('value is clamped so bad data cannot overflow the bar', (t) async {
    await t.pumpWidget(const MaterialApp(
      home: AnimatedLinearProgress(value: 1.7, color: Colors.blue),
    ));
    await t.pumpAndSettle();
    expect(
      t.widget<LinearProgressIndicator>(
          find.byType(LinearProgressIndicator)).value,
      1.0,
    );
  });
}
