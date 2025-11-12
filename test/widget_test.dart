import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:devmob_gestionrepas/main.dart';

void main() {
  testWidgets('Vérifie que le texte Bonjour DEVMOB ! est affiché', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Vérifie que le texte est présent
    expect(find.text('Bonjour DEVMOB !'), findsOneWidget);
  });
}
