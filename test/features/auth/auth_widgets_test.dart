import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/features/auth/widgets/custom_border.dart';
import 'package:foodplanner/features/auth/widgets/custom_text_form_filed.dart';

void main() {
  testWidgets('CustomBorder builds without ScreenUtil setup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: CustomBorder(text: 'or')),
      ),
    );
    expect(find.text('or'), findsOneWidget);
  });

  testWidgets('CustomTextFormField.email builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextFormField.email(controller: TextEditingController()),
        ),
      ),
    );
    expect(find.text('Email'), findsOneWidget);
  });
}
