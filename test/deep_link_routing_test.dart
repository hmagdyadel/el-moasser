import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:el_moasser_app/core/routing/app_router.dart';
import 'package:el_moasser_app/features/deep_link/ui.dart';

/// Builds the route the router produced for [path] and reports the deep link
/// code it resolved, or null when the path was not treated as a deep link.
Future<String?> resolvedCode(WidgetTester tester, String path) async {
  String? code;
  var isDeepLink = false;

  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) {
          final route = AppRouter().generateRoute(RouteSettings(name: path));
          final page = (route as MaterialPageRoute).builder(context);
          if (page is DeepLink) {
            isDeepLink = true;
            code = page.route;
          }
          return const SizedBox();
        },
      ),
    ),
  );

  return isDeepLink ? (code ?? '') : null;
}

void main() {
  testWidgets('bare code resolves (gps-eg.org form)', (t) async {
    expect(await resolvedCode(t, '/dy00qCb6'), 'dy00qCb6');
  });

  testWidgets('app-prefixed code resolves (gps.com.eg form)', (t) async {
    expect(await resolvedCode(t, '/app/dy00qCb6'), 'dy00qCb6');
  });

  testWidgets('both link shapes yield the same code', (t) async {
    final prefixed = await resolvedCode(t, '/app/abc123');
    final bare = await resolvedCode(t, '/abc123');
    expect(prefixed, bare);
    expect(prefixed, 'abc123');
  });

  testWidgets('prefix match is case-insensitive', (t) async {
    expect(await resolvedCode(t, '/App/dy00qCb6'), 'dy00qCb6');
  });

  testWidgets('a code that is itself "app" still works', (t) async {
    expect(await resolvedCode(t, '/app/app'), 'app');
  });

  testWidgets('trailing slash is tolerated', (t) async {
    expect(await resolvedCode(t, '/app/dy00qCb6/'), 'dy00qCb6');
  });

  testWidgets('unknown deep paths are not force-fit into a code', (t) async {
    // A bare `.last` would have turned this into a bogus "c" lookup.
    expect(await resolvedCode(t, '/a/b/c'), isNull);
  });
}
