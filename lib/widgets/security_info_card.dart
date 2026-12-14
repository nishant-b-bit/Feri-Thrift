import 'package:flutter/material.dart';
import '../constants/colors.dart';

class SecurityInfoCard extends StatelessWidget {
  final String text;
  final IconData icon;
  final double iconSize;

  const SecurityInfoCard({
    super.key,
    required this.text,
    this.icon = Icons.verified_user_outlined,
    this.iconSize = 95,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primaryGreen,
          size: iconSize,
        ),
        const SizedBox(height: 12),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 13,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
