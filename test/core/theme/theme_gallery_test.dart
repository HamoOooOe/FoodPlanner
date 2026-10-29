import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/core/theme/theme_gallery_screen.dart';

void main() {
  testWidgets('gallery shows tokens and switches to dark', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ThemeGalleryScreen(googleFonts: false)),
    );
    expect(find.text('Theme Gallery'), findsOneWidget);
    expect(find.text('Colors - light'), findsOneWidget);
    expect(find.text('accent'), findsOneWidget);
    expect(
      Theme.of(tester.element(find.text('Colors - light'))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('Colors - light'))).brightness,
      Brightness.dark,
    );

    await tester.scrollUntilVisible(
      find.text('Colors - dark'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Colors - dark'), findsOneWidget);
  });
}
