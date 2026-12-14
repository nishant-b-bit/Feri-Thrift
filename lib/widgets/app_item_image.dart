import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class AppItemImage extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final BoxFit fit;
  final IconData fallbackIcon;

  const AppItemImage({
    super.key,
    required this.imagePath,
    this.width = 60,
    this.height = 60,
    this.borderRadius = 8,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.checkroom_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final fallbackWidget = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: Icon(
          fallbackIcon,
          color: AppColors.primary,
          size: width * 0.45,
        ),
      ),
    );

    if (imagePath.isEmpty) {
      return fallbackWidget;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imagePath.startsWith('http')
          ? Image.network(
              imagePath,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (context, error, stackTrace) => fallbackWidget,
            )
          : Image.asset(
              imagePath,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (context, error, stackTrace) => fallbackWidget,
            ),
    );
  }
}
