import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab02_grade/main.dart';

void main() {
  testWidgets('GradePage renders average and student cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GradeApp());

    expect(find.textContaining('Lab L2 ·'), findsOneWidget);
    expect(find.text('Average: 71.3 · B'), findsOneWidget);
    expect(find.text('Nok Srisuk'), findsOneWidget);
    expect(find.text('Chai'), findsOneWidget);
    expect(
      find.text('Supitcha Wongsawat-Rattanaporn Na Ayutthaya'),
      findsOneWidget,
    );
  });

  testWidgets('GradePage switches to Row on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(900, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const GradeApp());
    await tester.pumpAndSettle();

    expect(find.byType(Row), findsWidgets);
  });
}