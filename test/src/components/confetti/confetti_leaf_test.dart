import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/confetti/model/confetti_particle.dart';
import 'package:impaktfull_ui/src/components/confetti/painter/confetti_painter.dart';
import 'package:material_ui/material_ui.dart';

import '../_data_display_test_helpers.dart';

Future<void> _pump(WidgetTester tester, Widget confetti) => tester.pumpWidget(
      ImpaktfullUiApp(
        showDebugFlag: false,
        title: 'test',
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 200, height: 40, child: confetti),
        ),
      ),
    );

Finder get _customPaint => find.descendant(
      of: find.byType(ImpaktfullUiConfetti),
      matching: find.byType(CustomPaint),
    );

List<ImpaktfullUiConfettiParticle> _particles(WidgetTester tester) =>
    (tester.widget<CustomPaint>(_customPaint).painter!
            as ImpaktfullUiConfettiPainter)
        .particles;

Future<void> _pumpFrames(WidgetTester tester, int count) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

/// Serves [testSvg] for every asset of the root bundle, which the confetti
/// uses to load its svg, and records the requested keys.
List<String> _serveSvg(WidgetTester tester) {
  final requestedKeys = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMessageHandler('flutter/assets', (message) async {
    requestedKeys.add(utf8.decode(message!.buffer.asUint8List()));
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(testSvg)));
  });
  addTearDown(() => messenger.setMockMessageHandler('flutter/assets', null));
  return requestedKeys;
}

void main() {
  testWidgets(
      'leaves fall, and the confetti stops once its duration is over and '
      'every particle left the screen', (tester) async {
    await _pump(
      tester,
      const ImpaktfullUiConfetti(
        type: ImpaktfullUiConfettiType.leaf,
        repeat: false,
        duration: Duration(milliseconds: 500),
        initialYOffset: 0,
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await _pumpFrames(tester, 3);
    final particles = _particles(tester);
    expect(particles, isNotEmpty);
    expect(
      particles.map((particle) => particle.type).toSet(),
      {ImpaktfullUiConfettiType.leaf},
    );
    final first = particles.first;
    final startY = first.position.dy;
    await _pumpFrames(tester, 2);
    expect(first.position.dy, greaterThan(startY));

    // The duration is compared with the real time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 600)),
    );
    // A leaf falls at most 3 pixels per frame: 40 pixels take 14 frames.
    await _pumpFrames(tester, 40);

    expect(_particles(tester), isEmpty);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('a leaf draws the svg of the asset', (tester) async {
    final requestedKeys = _serveSvg(tester);
    await _pump(
      tester,
      const ImpaktfullUiConfetti(
        type: ImpaktfullUiConfettiType.leaf,
        asset: ImpaktfullUiAsset.svg('leaf.svg', directory: 'assets'),
        initialYOffset: 0,
      ),
    );
    // Parsing the svg happens in real time.
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    await _pumpFrames(tester, 6);

    expect(requestedKeys, ['assets/leaf.svg']);
    expect(_particles(tester), isNotEmpty);
    expect(
      tester.renderObject(_customPaint),
      paints..something((method, arguments) => method == #drawPicture),
    );

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the svg of a package is loaded from that package',
      (tester) async {
    final requestedKeys = _serveSvg(tester);
    await _pump(
      tester,
      const ImpaktfullUiConfetti(
        type: ImpaktfullUiConfettiType.leaf,
        asset: ImpaktfullUiAsset.svg(
          'leaf.svg',
          directory: 'assets',
          package: 'my_package',
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    expect(requestedKeys, ['packages/my_package/assets/leaf.svg']);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a new duration is used the next time the confetti starts',
      (tester) async {
    Widget confetti(Duration duration, ImpaktfullUiConfettiType type) =>
        ImpaktfullUiConfetti(
          type: type,
          duration: duration,
          repeat: false,
        );
    await _pump(
      tester,
      confetti(const Duration(seconds: 30), ImpaktfullUiConfettiType.circle),
    );
    await tester.pump(const Duration(milliseconds: 200));

    // A new type starts the confetti again, with the new duration: it runs
    // 20 seconds longer than it adds particles, 21 seconds in total.
    await _pump(
      tester,
      confetti(const Duration(seconds: 1), ImpaktfullUiConfettiType.circle),
    );
    await _pump(
      tester,
      confetti(const Duration(seconds: 1), ImpaktfullUiConfettiType.square),
    );
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(tester.binding.hasScheduledFrame, isTrue);
    // With the old duration it would run for 50 seconds.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(tester.binding.hasScheduledFrame, isFalse);

    await tester.pumpWidget(const SizedBox());
  });
}
