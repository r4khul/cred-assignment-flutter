import 'package:credbills/core/network/api_client.dart';
import 'package:credbills/features/bills/data/repositories/bill_repository.dart';
import 'package:credbills/features/bills/presentation/screens/bills_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  ApiClient().initialize();
  runApp(const CredBillsApp());
}

class CredBillsApp extends StatelessWidget {
  const CredBillsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => BillRepository(ApiClient()),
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

