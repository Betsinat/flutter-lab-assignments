import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:registration_lab/main.dart';

void main() {
  testWidgets('Registration Form UI test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RegistrationApp());

    // Find AppBar title specifically (it's a Text widget inside AppBar)
    final appBarTitle = find.descendant(
      of: find.byType(AppBar),
      matching: find.text('Register'),
    );
    expect(appBarTitle, findsOneWidget);

    // Verify that form fields exist
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);

    // Find the Register button (specifically the button, not the title)
    final registerButton = find.widgetWithText(ElevatedButton, 'Register');
    expect(registerButton, findsOneWidget);

    // Test form validation - empty fields (tap register button)
    await tester.tap(registerButton);
    await tester.pump();

    // Verify validation messages appear
    expect(find.text('Please enter your name'), findsOneWidget);

    // Find all text fields
    final textFields = find.byType(TextFormField);

    // Enter valid name
    await tester.enterText(textFields.at(0), 'John Doe');
    await tester.pump();

    // Test invalid email
    await tester.enterText(textFields.at(1), 'invalidemail');
    await tester.tap(registerButton);
    await tester.pump();

    expect(find.text('Please enter a valid email'), findsOneWidget);

    // Enter valid email
    await tester.enterText(textFields.at(1), 'john@example.com');
    await tester.pump();

    // Enter password
    await tester.enterText(textFields.at(2), 'password123');
    await tester.pump();

    // Enter matching confirm password
    await tester.enterText(textFields.at(3), 'password123');
    await tester.pump();

    // Submit the form
    await tester.tap(registerButton);
    await tester.pump();

    // Verify success dialog appears
    expect(find.text('Registration Successful'), findsOneWidget);
    expect(find.text('Welcome, John Doe!'), findsOneWidget);
    expect(find.text('OK'), findsOneWidget);
  });
}
