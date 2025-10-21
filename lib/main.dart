import 'package:credbills/core/network/api_client.dart';
import 'package:credbills/features/bills/presentation/widgets/bill_card.dart';
import 'package:flutter/material.dart';

void main() {
  ApiClient().initialize();
  runApp(const CredBillsApp());
}

class CredBillsApp extends StatelessWidget {
  const CredBillsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cred bills',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text('Cred - assignment'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        body: ListView(
          children: const [
            BillCard(name: 'HDFC Bank', account: 'XXXX 1234', amount: "23,000"),
            BillCard(name: 'VIL', account: 'XXXX 4321', amount: "200"),
          ],
        ),
      ),
    );
  }
}

