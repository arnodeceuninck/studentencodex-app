import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:codex/main.dart';

void main() {
  testWidgets('The menu ends with a link to the website', (tester) async {
    tester.view.physicalSize = const Size(1080, 2160);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    // Keeping the screen on is up to the phone; pretend that it worked.
    tester.binding.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
      (_) async => const StandardMessageCodec().encodeMessage(<Object?>[null]),
    );

    await tester.runAsync(() async {
      await tester.pumpWidget(const MyApp());
      await Future<void>.delayed(const Duration(seconds: 2));
    });
    await tester.pump();

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final website = find.text('codex.arnodece.com');
    expect(website, findsOneWidget);
    for (final book in ['Antwerpse Codex', 'Rodex Oud']) {
      expect(tester.getCenter(find.text(book)).dy,
          lessThan(tester.getCenter(website).dy));
    }

    // Choosing a codex still works
    await tester.tap(find.text('Rodex Oud'));
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(seconds: 2)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Aan de oevers van de Schelde'), findsOneWidget);
  });
}
