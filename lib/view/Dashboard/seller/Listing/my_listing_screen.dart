import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'create_listing_screen.dart';
import 'edit_listing_screen.dart';
import 'sold_listing_screen.dart';

class MyListingScreen extends StatefulWidget {
  const MyListingScreen({super.key});

  @override
  State<MyListingScreen> createState() => _MyListingScreenState();
}

class _MyListingScreenState extends State<MyListingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _activeListings = [
    {
      'id': 'L001',
      'title': '90s Vintage Leather Biker Jacket',
      'price': 145.00,
      'views': 240,
      'likes': 38,
      'status': 'Active',
      'category': 'Outerwear',
      'size': 'L',
    },
    {
      'id': 'L002',
      'title': 'Retro Oversized Wool Knit Sweater',
      'price': 58.00,
      'views': 120,
      'likes': 19,
      'status': 'Active',
      'category': 'Sweaters',
      'size': 'M',
    },
    {
      'id': 'L003',
      'title': '70s Vintage Floral Summer Dress',
      'price': 65.00,
      'views': 95,
      'likes': 14,
      'status': 'Active',
      'category': 'Dresses',
      'size': 'S',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'My Inventory',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_a_photo_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateListingScreen(),
                ),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.accent,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Active (24)'),
            Tab(text: 'Drafts (3)'),
            Tab(text: 'Sold (18)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveListingsTab(),
          _buildDraftsTab(),
          const SoldListingScreen(),
        ],
      ),
    );
  }

  Widget _buildActiveListingsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _activeListings.length,
      itemBuilder: (context, index) {
        final item = _activeListings[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.chip.withOpacity(0.5)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.chip.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.checkroom, color: AppColors.primary, size: 36),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.chip.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${item['category']} • Size ${item['size']}',
                              style: const TextStyle(fontSize: 10, color: AppColors.muted),
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert, size: 20, color: AppColors.muted),
                            onSelected: (value) {
                              if (value == 'edit') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditListingScreen(listingId: item['id']),
                                  ),
                                );
                              } else if (value == 'delete') {
                                setState(() {
                                  _activeListings.removeAt(index);
                                });
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(value: 'edit', child: Text('Edit Listing')),
                              const PopupMenuItem(value: 'promote', child: Text('Promote Item')),
                              const PopupMenuItem(value: 'delete', child: Text('Delete Item')),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        item['title'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$${item['price'].toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.visibility_outlined, size: 14, color: AppColors.muted),
                          const SizedBox(width: 4),
                          Text('${item['views']} views', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                          const SizedBox(width: 12),
                          const Icon(Icons.favorite_border, size: 14, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Text('${item['likes']} likes', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDraftsTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.edit_note, size: 64, color: AppColors.muted),
          const SizedBox(height: 12),
          const Text(
            '3 Unfinished Drafts',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            'Complete your drafts to start earning.',
            style: TextStyle(color: AppColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateListingScreen(),
                ),
              );
            },
            child: const Text('Resume Draft', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
