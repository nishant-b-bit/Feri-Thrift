
import 'package:flutter/material.dart';

import '../feri_widgets.dart';

class RecentlyViewedScreen extends StatelessWidget {
  const RecentlyViewedScreen({super.key});

  final List<Map<String, String>> products = const [
    {'name': 'Vintage Jacket', 'price': 'NPR 3,850'},
    {'name': 'Black Hoodie', 'price': 'NPR 2,500'},
    {'name': 'Vintage Cap', 'price': 'NPR 800'},
    {'name': 'White T-Shirt', 'price': 'NPR 1,200'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Recently Viewed'),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 18,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            const Positioned.fill(
                              child: ProductImage(),
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
                              child: CircleAvatar(
                                radius: 17,
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  iconSize: 18,
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.favorite_border,
                                    color: FeriColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        product['price']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),

                      Text(
                        product['name']!,
                        style: const TextStyle(
                          color: FeriColors.muted,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Viewing history cleared'),
                  ),
                );
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Clear History'),
              style: OutlinedButton.styleFrom(
                foregroundColor: FeriColors.primary,
                minimumSize: const Size(double.infinity, 48),
                side: const BorderSide(
                  color: FeriColors.primary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

