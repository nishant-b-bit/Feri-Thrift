import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const StatusChip({
    super.key,
    required this.label,
    this.backgroundColor = AppColors.chip,
    this.textColor = AppColors.primary,
    this.icon,
    this.fontSize = 11,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  factory StatusChip.success({
    required String label,
    IconData? icon,
  }) {
    return StatusChip(
      label: label,
      backgroundColor: AppColors.success.withValues(alpha: 0.15),
      textColor: AppColors.success,
      icon: icon,
    );
  }

  factory StatusChip.warning({
    required String label,
    IconData? icon,
  }) {
    return StatusChip(
      label: label,
      backgroundColor: AppColors.warning.withValues(alpha: 0.15),
      textColor: AppColors.warning,
      icon: icon,
    );
  }

  factory StatusChip.accent({
    required String label,
    IconData? icon,
  }) {
    return StatusChip(
      label: label,
      backgroundColor: AppColors.accent.withValues(alpha: 0.15),
      textColor: AppColors.accent,
      icon: icon,
    );
  }

  factory StatusChip.primary({
    required String label,
    IconData? icon,
  }) {
    return StatusChip(
      label: label,
      backgroundColor: AppColors.primary.withValues(alpha: 0.15),
      textColor: AppColors.primary,
      icon: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 2, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
