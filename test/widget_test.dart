// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:github_copilot_demo/main.dart';

void main() {
  testWidgets('Counter increment, decrement and reset', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Increment and verify.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Increment'));
    await tester.pump();
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    // Decrement and verify.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Decrement'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // Increment twice, then reset and verify.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Increment'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Increment'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Reset'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(find.text('2'), findsNothing);
  });
}
