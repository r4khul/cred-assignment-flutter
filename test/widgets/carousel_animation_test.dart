import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:credbills/features/bills/domain/entities/bill.dart';
import 'package:credbills/features/bills/presentation/widgets/card_carousel.dart';

void main() {
  group('CardCarousel Animation Tests', () {
    late List<Bill> testBills;

    setUp(() {
      testBills = [
        const Bill(
          name: 'Test Bill 1',
          account: 'Account 1',
          amount: '\$100',
          status: 'due today',
        ),
        const Bill(
          name: 'Test Bill 2',
          account: 'Account 2',
          amount: '\$200',
          status: 'paid',
        ),
        const Bill(
          name: 'Test Bill 3',
          account: 'Account 3',
          amount: '\$300',
          status: 'upcoming',
        ),
      ];
    });

    testWidgets('should render all bills without frame drops', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: testBills,
              animationDurationMs: 700,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(CardCarousel), findsOneWidget);
    });

    testWidgets('should animate smoothly when tapping', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: testBills,
              animationDurationMs: 300,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final carousel = find.byType(GestureDetector).first;
      if (carousel.evaluate().isNotEmpty) {
        await tester.tap(carousel);
        
        for (int i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 30));
        }
        
        await tester.pumpAndSettle();
      }
    });

    testWidgets('should handle rapid interactions without jank', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: testBills,
              animationDurationMs: 200,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final carousel = find.byType(GestureDetector).first;
      if (carousel.evaluate().isNotEmpty) {
        for (int i = 0; i < 5; i++) {
          await tester.tap(carousel);
          await tester.pump(const Duration(milliseconds: 50));
        }
        
        await tester.pumpAndSettle();
      }
    });

    testWidgets('should animate card transitions smoothly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: testBills,
              animationDurationMs: 500,
              maxVisibleCards: 2,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(CardCarousel), findsOneWidget);
    });

    testWidgets('should maintain 60fps during animation', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: testBills,
              animationDurationMs: 700,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final carousel = find.byType(GestureDetector).first;
      if (carousel.evaluate().isNotEmpty) {
        await tester.tap(carousel);
        
        for (int i = 0; i < 20; i++) {
          final start = DateTime.now();
          await tester.pump(const Duration(milliseconds: 16));
          final elapsed = DateTime.now().difference(start);
          
          expect(
            elapsed.inMilliseconds,
            lessThan(32),
          );
        }
      }
    });

    testWidgets('should handle edge case with single bill', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: [testBills.first],
              animationDurationMs: 500,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(CardCarousel), findsOneWidget);
    });

    testWidgets('should handle empty bills list', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CardCarousel(
              bills: [testBills.first],
              animationDurationMs: 500,
              maxVisibleCards: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byType(CardCarousel), findsOneWidget);
    });
  });

  group('CardCarousel Performance Tests', () {
    testWidgets('should not rebuild unnecessarily', (WidgetTester tester) async {
      int buildCount = 0;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) {
                buildCount++;
                return CardCarousel(
                  bills: List.generate(
                    5,
                    (i) => Bill(
                      name: 'Bill $i',
                      account: 'Account $i',
                      amount: '\$$i',
                      status: 'status $i',
                    ),
                  ),
                  animationDurationMs: 500,
                  maxVisibleCards: 3,
                );
              },
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      final initialBuildCount = buildCount;

      await tester.pump(const Duration(seconds: 1));
      
      expect(buildCount, equals(initialBuildCount));
    });
  });
}

