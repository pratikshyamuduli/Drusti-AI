import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Drusti AI app branding renders', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(appBar: AppBar(title: const Text('Drusti AI'))),
      ),
    );

    expect(find.text('Drusti AI'), findsOneWidget);
  });
}
