import 'package:cached_network_image/cached_network_image.dart';
import 'package:credbills/core/utils/color_utils.dart';
import 'package:credbills/features/bills/presentation/widgets/flipper_text.dart';
import 'package:flutter/material.dart';
import '../../data/models/bill_model.dart';

class BillCard extends StatelessWidget {
  final BillModel bill;
  final int stackPosition;

  const BillCard({super.key, required this.bill, this.stackPosition = 0});

  @override
  Widget build(BuildContext context) {
    final shadows = stackPosition > 0
        ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.03 + (stackPosition * 0.01)),
              blurRadius: 6.0 + (stackPosition * 1.0),
              offset: Offset(0, 1.0 + stackPosition * 0.3),
            ),
          ]
        : const <BoxShadow>[];

    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 0.6, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFD4D4D4), width: 1.2),
        boxShadow: shadows,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            _buildLogo(),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    bill.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    bill.account,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPayButton(),
                const SizedBox(height: 12),
                _buildStatus(),
              ],
            ),
          ],
        ),
      ),
    );
  }
Widget _buildLogo() {
    final bgColor = ColorUtils.parseHex(bill.logoBgColor) ?? Colors.white;

    if (bill.logoUrl != null && bill.logoUrl!.isNotEmpty) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade200, width: 0.5),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: CachedNetworkImage(
            imageUrl: bill.logoUrl!,
            fit: BoxFit.contain,
            placeholder: (context, url) => Container(
              color: bgColor,
              child: const Center(
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: bgColor,
              child: const Icon(Icons.image_not_supported_outlined, size: 20),
            ),
          ),
        ),
      );
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200, width: 0.5),
      ),
      child: const Icon(Icons.account_balance_wallet_outlined, size: 20),
    );
  }

  Widget _buildPayButton() {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Center(
        child: Text(
          'Pay ${_formatAmount(bill.amount)}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

Widget _buildStatus() {
    const buttonWidth = 120.0;

    if (bill.flipperConfig != null) {
      return SizedBox(
        width: buttonWidth,
        child: Center(
          child: FlipperTextWidget(
            config: bill.flipperConfig!,
            fallbackText: bill.status,
            textStyle: const TextStyle(
              fontSize: 10,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: buttonWidth,
      child: Center(
        child: Text(
          bill.status.toLowerCase(),
          style: const TextStyle(
            fontSize: 10,
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
  String _formatAmount(String amount) {
    String cleanAmount = amount.replaceAll(RegExp(r'[₹,\s]'), '');
    double? value = double.tryParse(cleanAmount);

    if (value == null) return amount;

    if (value >= 10000000) {
      double crores = value / 10000000;
      return crores % 1 == 0
          ? '₹${crores.toInt()}Cr'
          : '₹${crores.toStringAsFixed(2)}Cr';
    } else if (value >= 100000) {
      double lakhs = value / 100000;
      return lakhs % 1 == 0
          ? '₹${lakhs.toInt()}L'
          : '₹${lakhs.toStringAsFixed(2)}L';
    } else {
      return value % 1 == 0
          ? '₹${value.toInt()}'
          : '₹${value.toStringAsFixed(2)}';
    }
  }
}
