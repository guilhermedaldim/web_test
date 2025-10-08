import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:web_test/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('semantics integration test', () {
    testWidgets('click link', (tester) async {
      await tester.pumpWidget(MainApp());

      await Future.delayed(const Duration(seconds: 1));

      expect(find.text('0'), findsWidgets);

      final link = find.byKey(const ValueKey('link'));

      expect(link, findsOneWidget);

      await Future.delayed(const Duration(seconds: 1));

      await tester.tap(link);

      await tester.pumpAndSettle();

      await Future.delayed(const Duration(seconds: 1));

      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('click button', (tester) async {
      await tester.pumpWidget(MainApp());

      await Future.delayed(const Duration(seconds: 1));

      expect(find.text('0'), findsWidgets);

      final button = find.byKey(const ValueKey('button'));

      expect(button, findsOneWidget);

      await Future.delayed(const Duration(seconds: 1));

      await tester.tap(button);

      await tester.pumpAndSettle();

      await Future.delayed(const Duration(seconds: 1));

      expect(find.text('1'), findsOneWidget);
    });
  });
}
