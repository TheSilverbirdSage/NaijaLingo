import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naijalingo/core/widgets/app_logo.dart';

void main() {
  testWidgets('App logo renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: Center(child: AppLogo())),
      ),
    );

    expect(find.byType(AppLogo), findsOneWidget);
  });
}
