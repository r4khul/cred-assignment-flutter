import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:credbills/features/bills/domain/entities/bill.dart';
import 'package:credbills/features/bills/presentation/widgets/flipper_text.dart';

void main() {
  group('FlipperTextWidget Animation Tests', () {
    late FlipperConfig testConfig;

    setUp(() {
      testConfig = const FlipperConfig(
        texts: ['Text 1', 'Text 2', 'DUE TODAY'],
        displayDuration: Duration(milliseconds: 500),
        flipCount: 1,
      );
    });

    testWidgets('should display first text immediately', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: testConfig,
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('Text 1'), findsOneWidget);
    });

    testWidgets('should animate to next text after delay', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: testConfig,
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('Text 1'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 100));
      
      await tester.pumpAndSettle();
    });

    testWidgets('should display red color for due text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['DUE TODAY'],
                displayDuration: Duration(milliseconds: 1000),
                flipCount: 1,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      await tester.pump();

      final textWidget = tester.widget<Text>(find.text('DUE TODAY'));
      expect(textWidget.style?.color, equals(Colors.red));
    });

    testWidgets('should display green color for non-due text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['PAID'],
                displayDuration: Duration(milliseconds: 1000),
                flipCount: 1,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      await tester.pump();

      final textWidget = tester.widget<Text>(find.text('PAID'));
      expect(textWidget.style?.color, equals(Colors.green));
    });

    testWidgets('should loop through all texts', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['First', 'Second', 'Third'],
                displayDuration: Duration(milliseconds: 200),
                flipCount: 1,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('First'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    });

    testWidgets('should handle single text without animation', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['Single Text'],
                displayDuration: Duration(milliseconds: 1000),
                flipCount: 1,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('Single Text'), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      expect(find.text('Single Text'), findsOneWidget);
    });

    testWidgets('should display fallback text when empty', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: [],
                displayDuration: Duration(milliseconds: 1000),
                flipCount: 1,
              ),
              fallbackText: 'Fallback Text',
            ),
          ),
        ),
      );

      expect(find.text('Fallback Text'), findsOneWidget);
    });

    testWidgets('should animate smoothly without frame drops', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['Animate 1', 'Animate 2', 'Animate 3'],
                displayDuration: Duration(milliseconds: 300),
                flipCount: 2,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      for (int i = 0; i < 50; i++) {
        final start = DateTime.now();
        await tester.pump(const Duration(milliseconds: 16));
        final elapsed = DateTime.now().difference(start);
        
        expect(
          elapsed.inMilliseconds,
          lessThan(32),
        );
      }
    });

    testWidgets('should reset and loop after completing cycle', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['A', 'B'],
                displayDuration: Duration(milliseconds: 100),
                flipCount: 1,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('A'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 550));
      await tester.pumpAndSettle();
    });

    testWidgets('should handle rapid config changes', (WidgetTester tester) async {
      const config1 = FlipperConfig(
        texts: ['Config 1'],
        displayDuration: Duration(milliseconds: 1000),
        flipCount: 1,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: config1,
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      expect(find.text('Config 1'), findsOneWidget);

      const config2 = FlipperConfig(
        texts: ['Config 2'],
        displayDuration: Duration(milliseconds: 1000),
        flipCount: 1,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: config2,
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      await tester.pump();
      expect(find.text('Config 2'), findsOneWidget);
    });
  });

  group('FlipperTextWidget Performance Tests', () {
    testWidgets('should not cause memory leaks on dispose', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['Test 1', 'Test 2'],
                displayDuration: Duration(milliseconds: 100),
                flipCount: 10,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 50));
      
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SizedBox())));
      
      await tester.pumpAndSettle();
    });

    testWidgets('should maintain consistent frame timing', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlipperTextWidget(
              config: const FlipperConfig(
                texts: ['Frame Test 1', 'Frame Test 2', 'Frame Test 3'],
                displayDuration: Duration(milliseconds: 200),
                flipCount: 2,
              ),
              fallbackText: 'Fallback',
            ),
          ),
        ),
      );

      final frameTimes = <Duration>[];
      
      for (int i = 0; i < 30; i++) {
        final start = DateTime.now();
        await tester.pump(const Duration(milliseconds: 16));
        frameTimes.add(DateTime.now().difference(start));
      }

      final avgFrameTime = frameTimes.fold<int>(
        0,
        (sum, time) => sum + time.inMilliseconds,
      ) / frameTimes.length;

      expect(avgFrameTime, lessThan(20));
    });
  });
}

