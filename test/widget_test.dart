import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_projet/main.dart';

void main() {
    testWidgets('App starts without crashing', (WidgetTester tester) async {
        // Build the application
        await tester.pumpWidget(const MyApp());

        // Verify that the root widget is a MaterialApp
        expect(find.byType(MaterialApp), findsOneWidget);
    });
}
