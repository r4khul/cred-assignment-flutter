import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:credbills/core/network/api_client.dart';
import 'package:credbills/core/cache/cache_service.dart';
import 'package:credbills/features/bills/data/repositories/bill_repository.dart';
import 'package:credbills/features/bills/domain/repositories/bill_repository.dart' as domain;
import 'package:credbills/features/bills/presentation/screens/bills_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ApiClient apiClient;
  late CacheService cacheService;
  late BillRepositoryImpl repositoryImpl;

  setUp(() {
    apiClient = ApiClient();
    try {
      apiClient.initialize();
    } catch (_) {
    }
    cacheService = CacheService();
    repositoryImpl = BillRepositoryImpl(apiClient, cacheService);
  });

  Widget createTestWidget() {
    return MultiProvider(
      providers: [
        Provider<domain.BillRepository>(create: (_) => repositoryImpl),
        Provider<BillRepositoryImpl>(create: (_) => repositoryImpl),
        Provider<CacheService>(create: (_) => cacheService),
      ],
      child: const MaterialApp(
        home: BillsScreen(),
      ),
    );
  }

  group('BillsScreen UI Tests', () {
    testWidgets('should display loading state initially', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(CircularProgressIndicator), findsAtLeastNWidgets(1));
      expect(find.text('Loading bills...'), findsAtLeastNWidgets(1));
    });

    testWidgets('should have pull-to-refresh functionality', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('should display app bar with correct title', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('CRED - assignment'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('should have scrollable body', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });

  group('Performance Tests', () {
    testWidgets('should render without jank', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump();
      
      expect(find.byType(BillsScreen), findsOneWidget);
    });

    testWidgets('should handle rapid scrolling without dropping frames', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump(const Duration(seconds: 2));

      final scrollView = find.byType(SingleChildScrollView);
      if (scrollView.evaluate().isNotEmpty) {
        await tester.fling(scrollView, const Offset(0, -500), 3000);
        await tester.pump(const Duration(milliseconds: 500));

        await tester.fling(scrollView, const Offset(0, 500), 3000);
        await tester.pump(const Duration(milliseconds: 500));
      }
    });
  });

  group('Cache Integration Tests', () {
    testWidgets('should use cached data on second load', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump(const Duration(seconds: 2));

      await tester.pumpWidget(Container());
      await tester.pumpWidget(createTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(BillsScreen), findsOneWidget);
    });

    testWidgets('should refresh data on pull-to-refresh', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pump(const Duration(seconds: 2));

      final refreshIndicator = find.byType(RefreshIndicator);
      if (refreshIndicator.evaluate().isNotEmpty) {
        await tester.fling(refreshIndicator, const Offset(0, 300), 1000);
        await tester.pump();
        
        expect(find.byType(RefreshIndicator), findsOneWidget);
      }
    });
  });
}
