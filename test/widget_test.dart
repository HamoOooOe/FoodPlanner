import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/app.dart';

void main() {
  testWidgets('splash goes to the 5-tab shell', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: FoodPlannerApp(googleFonts: false)),
    );
    expect(find.text('Food Planner'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    for (final label in <String>[
      'Home',
      'Search',
      'Favorites',
      'Planner',
      'Profile',
    ]) {
      expect(find.text(label), findsWidgets);
    }
  });

  testWidgets('tapping a tab switches the screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: FoodPlannerApp(googleFonts: false)),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.construction_outlined), findsOneWidget);
  });
}
