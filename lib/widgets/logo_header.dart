import 'package:flutter/material.dart';
import '../constants/app_image.dart';
import '../constants/colors.dart';

class AppLogoHeader extends StatelessWidget {
  final double size;
  final IconData fallbackIcon;
  final IconData? centerIcon;

  const AppLogoHeader({
    super.key,
    this.size = 105,
    this.fallbackIcon = Icons.checkroom,
    this.centerIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: const BoxDecoration(
        color: AppColors.logoBg,
        shape: BoxShape.circle,
      ),
      clipBehavior: Clip.antiAlias,
      child: centerIcon != null
          ? Icon(
              centerIcon,
              color: AppColors.primaryGreen,
              size: size * 0.48,
            )
          : Image.asset(
              AppImages.logo,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  fallbackIcon,
                  color: AppColors.primaryGreen,
                  size: size * 0.48,
                );
              },
            ),
    );
  }
}
