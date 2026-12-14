
import 'package:flutter/material.dart';

// Feri Thrift theme colours
class FeriColors {
  static const Color background = Color(0xFFF7F6EC);
  static const Color primary = Color(0xFF204F3C);
  static const Color secondary = Color(0xFFA6B59A);
  static const Color card = Color(0xFFEFEFE3);
  static const Color text = Color(0xFF252820);
  static const Color muted = Color(0xFF85877D);
}

// Common app bar
class FeriAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;

  const FeriAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: FeriColors.background,
      foregroundColor: FeriColors.text,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

// Reusable section heading
class FeriSectionTitle extends StatelessWidget {
  final String title;

  const FeriSectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 18),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: FeriColors.text,
        ),
      ),
    );
  }
}

// Reusable green button
class FeriButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData? icon;

  const FeriButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon == null
            ? const SizedBox.shrink()
            : Icon(icon, size: 18),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: FeriColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

// Product image placeholder
class ProductImage extends StatelessWidget {
  final double height;

  const ProductImage({
    super.key,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E0D1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(
        Icons.checkroom_outlined,
        size: 55,
        color: FeriColors.primary,
      ),
    );
  }
}

// Reusable specification row
class SpecificationRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const SpecificationRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, size: 18, color: FeriColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: FeriColors.muted),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

// Common seller profile picture placeholder
class SellerAvatar extends StatelessWidget {
  const SellerAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 30,
      backgroundColor: FeriColors.secondary,
      child: Icon(
        Icons.person,
        color: FeriColors.primary,
        size: 35,
      ),
    );
  }
}

