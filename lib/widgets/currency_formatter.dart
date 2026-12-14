import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class CurrencyFormatter {
  /// Format double amount to Nepali Rupees format e.g. "Rs. 2,400"
  static String formatNpr(double amount) {
    final formatted = amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+$)'),
          (match) => '${match[1]},',
        );
    return 'Rs. $formatted';
  }

  /// Format double amount to USD format e.g. "$145.00"
  static String formatUsd(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }
}

class AppPriceText extends StatelessWidget {
  final double amount;
  final bool isUsd;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  const AppPriceText({
    super.key,
    required this.amount,
    this.isUsd = false,
    this.fontSize = 15,
    this.fontWeight = FontWeight.bold,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final priceString = isUsd
        ? CurrencyFormatter.formatUsd(amount)
        : CurrencyFormatter.formatNpr(amount);

    return Text(
      priceString,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
