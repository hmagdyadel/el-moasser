import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

double scaleOf(WidgetTester t, Key k) => t
    .widget<AnimatedScale>(find
        .descendant(of: find.byKey(k), matching: find.byType(AnimatedScale))
        .first)
    .scale;


void main() {
  testWidgets('scales down while pressed, restores on release', (t) async {
    const k = Key('btn');
    await t.pumpWidget(MaterialApp(
      home: PressScale(key: k, onTap: () {}, child: const SizedBox(width: 100, height: 100)),
    ));
    expect(scaleOf(t, k), 1.0);

    final g = await t.startGesture(t.getCenter(find.byKey(k)));
    await t.pump();
    expect(scaleOf(t, k), lessThan(1.0));

    // Hold past the press animation so this covers a deliberate press; the
    // fast-tap case has its own test below.
    await t.pump(const Duration(milliseconds: 150));
    await g.up();
    await t.pumpAndSettle();
    expect(scaleOf(t, k), 1.0);
  });

  testWidgets('null onTap does not animate', (t) async {
    const k = Key('inert');
    await t.pumpWidget(MaterialApp(
      home: PressScale(key: k, onTap: null, child: const SizedBox(width: 100, height: 100)),
    ));
    final g = await t.startGesture(t.getCenter(find.byKey(k)));
    await t.pump();
    expect(scaleOf(t, k), 1.0);
    await g.up();
  });

  testWidgets('inner press does not scale the outer card', (t) async {
    const outer = Key('card');
    const inner = Key('menu');
    var outerTaps = 0, innerTaps = 0;

    await t.pumpWidget(MaterialApp(
      home: Center(
        child: PressScale(
          key: outer,
          onTap: () => outerTaps++,
          child: SizedBox(
            width: 300, height: 300,
            child: Align(
              alignment: Alignment.topLeft,
              child: PressScale(
                key: inner,
                onTap: () => innerTaps++,
                child: const SizedBox(width: 50, height: 50),
              ),
            ),
          ),
        ),
      ),
    ));

    // Press the inner button.
    final g = await t.startGesture(t.getCenter(find.byKey(inner)));
    await t.pump();
    expect(scaleOf(t, inner), lessThan(1.0), reason: 'inner should shrink');
    expect(scaleOf(t, outer), 1.0, reason: 'outer must stay still');
    await g.up();
    await t.pumpAndSettle();

    expect(innerTaps, 1);
    expect(outerTaps, 0, reason: 'only the innermost handler fires');
  });

  testWidgets('outer still scales when pressed away from inner', (t) async {
    const outer = Key('card');
    const inner = Key('menu');
    await t.pumpWidget(MaterialApp(
      home: Center(
        child: PressScale(
          key: outer, onTap: () {},
          child: SizedBox(
            width: 300, height: 300,
            child: Align(
              alignment: Alignment.topLeft,
              child: PressScale(key: inner, onTap: () {},
                child: const SizedBox(width: 50, height: 50)),
            ),
          ),
        ),
      ),
    ));

    final g = await t.startGesture(t.getCenter(find.byKey(outer)));
    await t.pump();
    expect(scaleOf(t, outer), lessThan(1.0));
    await g.up();
  });

  testWidgets('a fast tap still holds the shrink long enough to be seen',
      (t) async {
    const k = Key('quick');
    await t.pumpWidget(MaterialApp(
      home: PressScale(
          key: k,
          onTap: () {},
          child: const SizedBox(width: 100, height: 100)),
    ));

    // Tap far quicker than the 90ms press animation, as a real user does.
    final g = await t.startGesture(t.getCenter(find.byKey(k)));
    await t.pump(const Duration(milliseconds: 20));
    await g.up();

    // Immediately after release the widget must still be held down, otherwise
    // the shrink gets retargeted mid-flight and reads as a twitch.
    await t.pump();
    expect(scaleOf(t, k), lessThan(1.0),
        reason: 'press must survive a 20ms tap');

    // ...and it must still return to rest afterwards.
    await t.pumpAndSettle();
    expect(scaleOf(t, k), 1.0);
  });

  testWidgets('scale is deep enough to notice', (t) async {
    const k = Key('depth');
    await t.pumpWidget(MaterialApp(
      home: PressScale(
          key: k,
          onTap: () {},
          child: const SizedBox(width: 100, height: 100)),
    ));
    final g = await t.startGesture(t.getCenter(find.byKey(k)));
    await t.pump();
    // Guards against the shrink being tuned away to something imperceptible,
    // without pinning the exact depth — that stays a design choice.
    expect(scaleOf(t, k), lessThanOrEqualTo(0.95));
    await g.up();
    await t.pumpAndSettle();
  });
}
