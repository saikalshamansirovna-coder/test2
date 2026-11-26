import 'package:calculator_app/features/calculator/presentation/pages/calculator_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final size in [const Size(400, 500), const Size(800, 360)]) {
    testWidgets('calculator fits ${size.width}x${size.height} layout', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: CalculatorPage())),
      );

      expect(tester.takeException(), isNull);
    });
  }
}
