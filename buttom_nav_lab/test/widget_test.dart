import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buttom_nav_lab/main.dart';

void main() {
  testWidgets('Bottom navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BottomNavApp());

    // Verify that the app bar title is correct
    expect(find.text('Bottom Navigation Demo'), findsOneWidget);

    // Verify that the Home screen is shown first with the button
    expect(find.text('Go to Details'), findsOneWidget);

    // Verify that the bottom navigation bar exists
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });
}
