import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../model/cart_item.dart';

class OrderSummaryCard extends StatelessWidget {
  final PriceBreakdown breakdown;

  const OrderSummaryCard({super.key, required this.breakdown});

  String _formatMoney(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if ((str.length - i) % 3 == 0 && i != 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return 'NPR $buffer';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ORDER SUMMARY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          _summaryRow(
            'Items subtotal (${breakdown.itemCount} items)',
            _formatMoney(breakdown.itemSubtotal),
          ),
          const SizedBox(height: 12),
          _summaryRow(
            breakdown.isFreeShipping ? 'Local Pickup' : 'Standard Delivery',
            breakdown.shippingFee == 0 ? 'Free' : _formatMoney(breakdown.shippingFee),
            valueColor: breakdown.shippingFee == 0 ? AppColors.primaryGreen : Colors.black87,
          ),
          if (breakdown.discount > 0) ...[
            const SizedBox(height: 12),
            _summaryRow(
              breakdown.discountLabel ?? 'Discount',
              '- ${_formatMoney(breakdown.discount)}',
              valueColor: AppColors.primaryGreen,
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Amount',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Includes local courier',
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
              Text(
                _formatMoney(breakdown.total),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {Color valueColor = Colors.black87}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: valueColor)),
      ],
    );
  }
}
