
import 'package:flutter/material.dart';

import '../feri_widgets.dart';

class ItemSpecificationsScreen extends StatelessWidget {
  const ItemSpecificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Product Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProductImage(height: 260),

            const SizedBox(height: 18),

            const Text(
              'Vintage Denim Jacket',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'NPR 3,850',
              style: TextStyle(
                fontSize: 20,
                color: FeriColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),

            const FeriSectionTitle('Specifications'),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                children: [
                  SpecificationRow(
                    icon: Icons.branding_watermark,
                    title: 'Brand',
                    value: 'Carhartt',
                  ),
                  SpecificationRow(
                    icon: Icons.checkroom,
                    title: 'Size',
                    value: 'Large (L)',
                  ),
                  SpecificationRow(
                    icon: Icons.circle,
                    title: 'Color',
                    value: 'Beige',
                  ),
                  SpecificationRow(
                    icon: Icons.texture,
                    title: 'Material',
                    value: 'Cotton Canvas',
                  ),
                  SpecificationRow(
                    icon: Icons.category,
                    title: 'Category',
                    value: 'Jacket',
                  ),
                ],
              ),
            ),

            const FeriSectionTitle('Description'),

            const Text(
              'Vintage jacket in good condition. '
                  'Comfortable material with a classic design.',
              style: TextStyle(
                height: 1.5,
                color: FeriColors.muted,
              ),
            ),

            const SizedBox(height: 25),

            FeriButton(
              title: 'Add to Cart',
              icon: Icons.shopping_cart_outlined,
              onPressed: () {},
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

