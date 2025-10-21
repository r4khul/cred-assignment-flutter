import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../widgets/card_carousel.dart';
import '../../domain/repositories/bill_repository.dart';
import '../../data/repositories/bill_repository.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  final GlobalKey<_BillSectionState> _lessThanTwoKey = GlobalKey();
  final GlobalKey<_BillSectionState> _moreThanTwoKey = GlobalKey();

  Future<void> _handleRefresh() async {
    await Future.wait([
      _lessThanTwoKey.currentState?._provider.refresh(lessThanTwo: true) ?? Future.value(),
      _moreThanTwoKey.currentState?._provider.refresh(lessThanTwo: false) ?? Future.value(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('CRED - assignment'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _BillSection(key: _lessThanTwoKey, lessThanTwo: true),
              const SizedBox(height: 20),
              _BillSection(key: _moreThanTwoKey, lessThanTwo: false),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _BillSection extends StatefulWidget {
  final bool lessThanTwo;

  const _BillSection({super.key, required this.lessThanTwo});

  @override
  State<_BillSection> createState() => _BillSectionState();
}

class _BillSectionState extends State<_BillSection> {
  late BillProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = BillProvider(
      context.read<BillRepository>(),
      context.read<BillRepositoryImpl>(),
    );
    _provider.fetchBills(lessThanTwo: widget.lessThanTwo);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Consumer<BillProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) return _buildLoading();
          if (provider.hasError) {
            return _buildError(
              provider.errorMessage!,
              () => provider.retry(lessThanTwo: widget.lessThanTwo),
            );
          }
          if (provider.hasData) {
            return CardCarousel(
              bills: provider.bills,
              animationDurationMs: provider.animationDurationMs,
              maxVisibleCards: provider.maxCardCount,
            );
          }
          return _buildEmpty();
        },
      ),
    );
  }

  Widget _buildLoading() {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading bills...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildError(String error, VoidCallback onRetry) {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red.shade400, size: 48),
            const SizedBox(height: 16),
            Text(
              'Failed to load bills',
              style: TextStyle(
                color: Colors.red.shade700,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              color: Colors.grey.shade400,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'No bills found',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
