import 'package:credbills/core/network/api_client.dart';
import 'package:credbills/core/cache/cache_service.dart';
import 'package:credbills/core/performance/performance_monitor.dart';
import 'package:credbills/features/bills/data/repositories/bill_repository.dart';
import 'package:credbills/features/bills/domain/repositories/bill_repository.dart' as domain;
import 'package:credbills/features/bills/presentation/screens/bills_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ApiClient().initialize();
  PerformanceMonitor().initialize();
  runApp(const CredBillsApp());
}

class CredBillsApp extends StatelessWidget {
  const CredBillsApp({super.key});
  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final cacheService = CacheService();
    final repositoryImpl = BillRepositoryImpl(apiClient, cacheService);

    return MultiProvider(
      providers: [
        Provider<domain.BillRepository>(create: (_) => repositoryImpl),
        Provider<BillRepositoryImpl>(create: (_) => repositoryImpl),
        Provider<CacheService>(create: (_) => cacheService),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TaskFlow Bills',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        home: const BillsScreen(),
      ),
    );
  }
}

