import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_exemplo/package_exemplo.dart';

void main() {
  testWidgets('TemperatureWidget exibe temperatura corretamente', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TemperatureWidget(temperature: 25.5, location: 'São Paulo'),
        ),
      ),
    );

    expect(find.text('26'), findsOneWidget);
    expect(find.text('°C'), findsOneWidget);
    expect(find.text('São Paulo'), findsOneWidget);
  });

  testWidgets('TemperatureWidget sem localização', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: TemperatureWidget(temperature: 30.0)),
      ),
    );

    expect(find.text('30'), findsOneWidget);
    expect(find.text('°C'), findsOneWidget);
  });
}
