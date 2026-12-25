import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class SoldListingScreen extends StatelessWidget {
  const SoldListingScreen({super.key});

  final List<Map<String, dynamic>> _soldItems = const [
    {
      'title': 'Retro Oversized Denim Jacket',
      'soldPrice': 85.00,
      'date': 'Oct 24, 2024',
      'buyer': 'Jordan P.',
    },
    {
      'title': 'Classic Brown Leather Boots',
      'soldPrice': 110.00,
      'date': 'Oct 20, 2024',
      'buyer': 'Elena R.',
    },
    {
      'title': 'Vintage Sunglasses Case Set',
      'soldPrice': 32.00,
      'date': 'Oct 15, 2024',
      'buyer': 'Marcus T.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _soldItems.length,
      itemBuilder: (context, index) {
        final item = _soldItems[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.chip.withOpacity(0.5)),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.chip.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.verified, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sold for \$${item['soldPrice'].toStringAsFixed(2)} to ${item['buyer']}',
                      style: const TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Sold on ${item['date']}',
                      style: const TextStyle(fontSize: 11, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
