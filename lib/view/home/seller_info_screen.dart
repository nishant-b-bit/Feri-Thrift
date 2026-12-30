import 'package:flutter/material.dart';
import '../feri_widgets.dart';

class SellerInfoScreen extends StatelessWidget {
  final String? sellerId;
  final String? sellerName;

  const SellerInfoScreen({
    super.key,
    this.sellerId,
    this.sellerName,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveName = sellerName ?? 'Retro Nepal';
    final handleName = '@${effectiveName.toLowerCase().replaceAll(' ', '_')}';
    final effectiveId = sellerId ?? 'seller_default';

    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Seller Information'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const SellerAvatar(),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          handleName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          effectiveName,
                          style: const TextStyle(
                            fontSize: 13,
                            color: FeriColors.muted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 17),
                            SizedBox(width: 4),
                            Text('4.8 (2.3k reviews)'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Verified Seller • ID: $effectiveId',
                          style: const TextStyle(
                            color: FeriColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const FeriSectionTitle('About Seller'),
            const Text(
              'Passionate about vintage fashion. '
              'Providing authentic thrift products '
              'and quality clothing.',
              style: TextStyle(
                height: 1.5,
                color: FeriColors.muted,
              ),
            ),
            const FeriSectionTitle('Seller Statistics'),
            Row(
              children: [
                _statCard(Icons.shopping_bag, '523', 'Items Sold'),
                const SizedBox(width: 10),
                _statCard(Icons.star, '98%', 'Response Rate'),
                const SizedBox(width: 10),
                _statCard(Icons.access_time, '1 hr', 'Response Time'),
              ],
            ),
            const FeriSectionTitle('Seller Location'),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.location_on, color: FeriColors.primary),
                  SizedBox(width: 10),
                  Text('Kathmandu, Nepal'),
                ],
              ),
            ),
            const FeriSectionTitle('More from this Seller'),
            const ProductImage(height: 180),
            const SizedBox(height: 25),
            FeriButton(
              title: 'Message Seller',
              icon: Icons.chat_outlined,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: FeriColors.card,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          children: [
            Icon(icon, color: FeriColors.primary),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
