import '../feri_widgets.dart';
import 'redeem_points_screen.dart';

import 'package:flutter/material.dart';


class PointSystemScreen extends StatelessWidget {
  const PointSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'My Rewards'),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: FeriColors.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.stars,
                    color: Colors.amber,
                    size: 42,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your Points',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  Text(
                    '250 pts',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Keep shopping to earn more!',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const FeriSectionTitle('How to Earn Points?'),

            _earningItem(
              Icons.shopping_cart_outlined,
              'Shop & Earn',
              '+10 points per purchase',
            ),

            _earningItem(
              Icons.star_outline,
              'Write a Review',
              '+20 points per review',
            ),

            _earningItem(
              Icons.person_add_alt_1,
              'Follow a Seller',
              '+5 points per follow',
            ),

            _earningItem(
              Icons.card_giftcard,
              'Daily Login',
              '+10 points daily',
            ),

            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: FeriColors.card,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reach 500 points!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Earn a special discount reward.'),

                  const SizedBox(height: 15),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.5,
                      minHeight: 10,
                      backgroundColor: Colors.white,
                      color: FeriColors.primary,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '250 / 500 pts',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            FeriButton(
              title: 'Redeem Points',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RedeemPointsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _earningItem(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: FeriColors.card,
            child: Icon(icon, color: FeriColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: FeriColors.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Import the redemption screen at the top of this file

