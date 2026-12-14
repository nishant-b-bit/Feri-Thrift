
import 'package:flutter/material.dart';

import '../feri_widgets.dart';

class FollowSellerScreen extends StatefulWidget {
  const FollowSellerScreen({super.key});

  @override
  State<FollowSellerScreen> createState() =>
      _FollowSellerScreenState();
}

class _FollowSellerScreenState
    extends State<FollowSellerScreen> {

  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Seller Profile'),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const SellerAvatar(),
                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '@kathmandu_vintage',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 16,
                            ),
                            Text(' 4.8 (2.3k reviews)'),
                          ],
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Verified Seller',
                          style: TextStyle(
                            color: FeriColors.primary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 5),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isFollowing = !isFollowing;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFollowing
                                ? 'You are now following this seller!'
                                : 'You unfollowed this seller.',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isFollowing
                          ? FeriColors.card
                          : FeriColors.primary,
                      foregroundColor: isFollowing
                          ? FeriColors.primary
                          : Colors.white,
                      elevation: 0,
                    ),
                    child: Text(
                      isFollowing ? 'Following' : 'Follow',
                    ),
                  ),
                ],
              ),
            ),

            const FeriSectionTitle('About Seller'),

            const Text(
              'Passionate about vintage fashion. '
                  'Fast delivery and genuine products!',
              style: TextStyle(
                height: 1.5,
                color: FeriColors.muted,
              ),
            ),

            const FeriSectionTitle('Seller Statistics'),

            Row(
              children: [
                _stat('523', 'Items Sold'),
                _stat('98%', 'Response Rate'),
                _stat('1 hr', 'Response Time'),
              ],
            ),

            const FeriSectionTitle('Seller Items'),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                final names = [
                  'Vintage Jacket',
                  'Black Hoodie',
                  'Vintage Cap',
                  'White T-Shirt',
                ];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: ProductImage(),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      names[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FeriColors.card,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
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

