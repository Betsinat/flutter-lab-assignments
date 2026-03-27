import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catalog_lab/main.dart';

void main() {
  testWidgets('Product Catalog UI test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CatalogApp());

    // Verify that the app bar title is correct
    expect(find.text('Catalog'), findsOneWidget);

    // Verify that products are displayed
    expect(find.text('Coffee Mug'), findsOneWidget);
    expect(find.text('\$12.99'), findsOneWidget);
    expect(find.text('Notebook'), findsOneWidget);
    expect(find.text('\$5.99'), findsOneWidget);
    expect(find.text('Pen Set'), findsOneWidget);
    expect(find.text('\$8.49'), findsOneWidget);
    expect(find.text('Backpack'), findsOneWidget);
    expect(find.text('\$49.99'), findsOneWidget);
    expect(find.text('Headphones'), findsOneWidget);
    expect(find.text('\$89.99'), findsOneWidget);
    expect(find.text('Smart Watch'), findsOneWidget);
    expect(find.text('\$199.99'), findsOneWidget);

    // Verify that the GridView exists
    expect(find.byType(GridView), findsOneWidget);

    // Verify that the Card widgets exist
    expect(find.byType(Card), findsWidgets);

    // Test tapping on a product
    await tester.tap(find.text('Coffee Mug'));
    await tester.pump();

    // Verify that snackbar appears
    expect(find.text('You selected Coffee Mug'), findsOneWidget);
  });
}
