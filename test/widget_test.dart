import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:responsive_recipe_book/main.dart'; // Your app entry point
import 'package:responsive_recipe_book/widgets/common/responsive_navigation.dart'; // Add this line 👈

void main() {
  testWidgets('App launches and shows ResponsiveNavigation', (
    WidgetTester tester,
  ) async {
    // Build the app
    await tester.pumpWidget(const ResponsiveRecipeBookApp());

    // Check widgets are present
    expect(find.byType(ResponsiveRecipeBookApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(
      find.byType(ResponsiveNavigation),
      findsOneWidget,
    ); // Make sure it's imported 👆
  });
}
