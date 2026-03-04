// Widget tests for Food Ordering Hermana.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const HermanansFoodOrderingApp());

    expect(find.text('Login'), findsNWidgets(2)); // title and button
    expect(find.text('Register as Customer'), findsOneWidget);
  });
}
