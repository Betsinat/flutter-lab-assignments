import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile_card_lab/main.dart';

void main() {
  testWidgets('Profile Card UI test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProfileCardApp());

    // Verify that the app bar title is correct
    expect(find.text('My Profile'), findsOneWidget);

    // Verify that the profile name is displayed
    expect(find.text('Alex Johnson'), findsOneWidget);

    // Verify that the job title is displayed
    expect(find.text('Flutter Developer'), findsOneWidget);

    // Verify that the icons exist
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.share), findsOneWidget);

    // Verify that the Card widget exists
    expect(find.byType(Card), findsOneWidget);

    // Verify that the Column widget exists
    expect(find.byType(Column), findsOneWidget);

    // Verify that the Row widget exists
    expect(find.byType(Row), findsOneWidget);
  });
}
