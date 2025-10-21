import 'package:flutter/material.dart';
import '../../data/models/bill_model.dart';
import 'bill_card.dart';

class CardCarousel extends StatelessWidget {
  final List<BillModel> bills;

  const CardCarousel({super.key, required this.bills});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 16),
        Column(children: bills.map((bill) => BillCard(bill: bill)).toList()),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'UPCOMING BILLS (${bills.length})',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              letterSpacing: 0.5,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'view all >',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
