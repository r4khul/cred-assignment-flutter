import 'package:flutter/material.dart';
import '../../data/models/bill_model.dart';
import 'bill_card.dart';

class CardCarousel extends StatefulWidget {
  final List<BillModel> bills;
  final int? maxVisibleCards;

  const CardCarousel({super.key, required this.bills, this.maxVisibleCards});

  @override
  State<CardCarousel> createState() => _CardCarouselState();
}

class _CardCarouselState extends State<CardCarousel> {
  int get _effectiveMaxCards {
    if (widget.maxVisibleCards != null && widget.maxVisibleCards! > 0) {
      return widget.maxVisibleCards!.clamp(1, widget.bills.length);
    }
    return widget.bills.length;
  }

  bool get _showCarousel => _effectiveMaxCards > 2;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildHeader(), const SizedBox(height: 16), _buildCardStack()],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'UPCOMING BILLS (${widget.bills.length})',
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

  Widget _buildCardStack() {
    if (!_showCarousel) {
      final cardsToShow = widget.bills.take(_effectiveMaxCards).toList();
      return Column(
        children: cardsToShow.map((bill) => BillCard(bill: bill)).toList(),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Text('Carousel mode - ${widget.bills.length} cards'),
      ),
    );
  }
}
