
import 'package:flutter/material.dart';

import '../feri_widgets.dart';

class RedeemPointsScreen extends StatefulWidget {
  const RedeemPointsScreen({super.key});

  @override
  State<RedeemPointsScreen> createState() =>
      _RedeemPointsScreenState();
}

class _RedeemPointsScreenState
    extends State<RedeemPointsScreen> {

  int selectedReward = 0;

  final List<Map<String, dynamic>> rewards = [
    {
      'name': 'Rs. 50 Off',
      'points': 200,
      'icon': Icons.discount_outlined,
    },
    {
      'name': 'Free Delivery',
      'points': 300,
      'icon': Icons.local_shipping_outlined,
    },
    {
      'name': 'Mystery Box',
      'points': 500,
      'icon': Icons.card_giftcard,
    },
  ];

  final int availablePoints = 250;

  @override
  Widget build(BuildContext context) {
    final reward = rewards[selectedReward];
    final canRedeem = availablePoints >= reward['points'];

    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Redeem Points'),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: FeriColors.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.stars,
                    color: Colors.amber,
                    size: 55,
                  ),
                  SizedBox(height: 10),
                  Text('Your Available Points'),
                  Text(
                    '250 pts',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: FeriColors.primary,
                    ),
                  ),
                ],
              ),
            ),

            const FeriSectionTitle('Choose Your Reward'),

            Expanded(
              child: ListView.builder(
                itemCount: rewards.length,
                itemBuilder: (context, index) {
                  final item = rewards[index];
                  final isSelected = selectedReward == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedReward = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? FeriColors.card
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? FeriColors.primary
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            item['icon'],
                            color: FeriColors.primary,
                            size: 30,
                          ),
                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text('${item['points']} points'),
                              ],
                            ),
                          ),

                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: FeriColors.primary,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: FeriColors.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline,
                      color: FeriColors.primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Points will be deducted once you confirm.',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            FeriButton(
              title: 'Redeem Reward',
              onPressed: () {
                if (!canRedeem) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Not enough points!'),
                    ),
                  );
                  return;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${reward['name']} redeemed successfully!',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

