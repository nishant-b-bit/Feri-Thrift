
import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  int selectedCategory = 0;

  final List<String> categories = [
    'All (4)',
    'Outerwear (2)',
    'Tops (1)',
    'Price Dropped',
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Carhartt Canvas Jacket',
      'seller': '@aarav_vintage',
      'price': '3,800',
      'oldPrice': '',
      'size': 'L',
      'condition': 'Good',
      'image': 'assets/images/products/jacket1.jpg',
      'category': 'Outerwear',
      'available': true,
      'priceDropped': false,
    },
    {
      'name': '90s Knitted Wool Sweater',
      'seller': '@maya_threads',
      'price': '1,950',
      'oldPrice': '2,200',
      'size': 'M',
      'condition': '',
      'image': 'assets/images/products/sweater1.jpg',
      'category': 'Tops',
      'available': true,
      'priceDropped': true,
    },
    {
      'name': 'Corduroy Sherpa Jacket',
      'seller': '@pokhara_thrift',
      'price': '2,400',
      'oldPrice': '',
      'size': 'XL',
      'condition': 'Like New',
      'image': 'assets/images/products/jacket2.jpg',
      'category': 'Outerwear',
      'available': true,
      'priceDropped': false,
    },
    {
      'name': 'Raw Denim Trucker Jacket',
      'seller': 'Archived piece',
      'price': '3,100',
      'oldPrice': '',
      'size': 'M',
      'condition': '',
      'image': 'assets/images/products/jacket3.jpg',
      'category': 'Outerwear',
      'available': false,
      'priceDropped': false,
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 0) return products;

    if (selectedCategory == 1) {
      return products
          .where((p) => p['category'] == 'Outerwear')
          .toList();
    }

    if (selectedCategory == 2) {
      return products
          .where((p) => p['category'] == 'Tops')
          .toList();
    }

    return products
        .where((p) => p['priceDropped'] == true)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    const darkGreen = Color(0xFF063D2D);
    const background = Color(0xFFF8F9F2);

    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: Column(
          children: [

            // APP BAR
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              child: Row(
                children: [
                  const Text(
                    'Feri',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text('•'),
                  const SizedBox(width: 10),
                  const Text(
                    'Wishlist',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none),
                  ),
                  const CircleAvatar(
                    radius: 19,
                    backgroundColor: Color(0xFFE5E8DB),
                    child: Icon(
                      Icons.person_outline,
                      color: darkGreen,
                    ),
                  ),
                ],
              ),
            ),

            // SCROLLABLE CONTENT
            Expanded(
              child: CustomScrollView(
                slivers: [

                  // WISHLIST HEADER
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        20, 15, 20, 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Wishlist',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECEBD9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  '4 saved pieces',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'Manage',
                                  style: TextStyle(
                                    color: darkGreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 3),

                          const Text(
                            'Conscious archives preserved in Kathmandu',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // CATEGORY FILTERS
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 45,
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final selected = selectedCategory == index;

                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(categories[index]),
                              selected: selected,
                              showCheckmark: false,
                              selectedColor: darkGreen,
                              backgroundColor: const Color(0xFFE9EAE3),
                              labelStyle: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : Colors.black87,
                                fontWeight: FontWeight.w600,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                                side: BorderSide.none,
                              ),
                              onSelected: (_) {
                                setState(() {
                                  selectedCategory = index;
                                });
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // PRICE DROP BANNER
                  if (selectedCategory == 0 ||
                      selectedCategory == 3)
                    SliverToBoxAdapter(
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(
                          20, 12, 20, 15,
                        ),
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: darkGreen,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 19,
                              backgroundColor: Color(0xFFB8EAD0),
                              child: Icon(
                                Icons.notifications_active_outlined,
                                color: darkGreen,
                                size: 21,
                              ),
                            ),

                            const SizedBox(width: 12),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Price drop detected',
                                    style: TextStyle(
                                      color: Color(0xFFB8EAD0),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '90s Knit Sweater is now NPR 1,950',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 19,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  // PRODUCT GRID
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          final product = filteredProducts[index];

                          return WishlistProductCard(
                            product: product,
                            onMoveToBag: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${product['name']} moved to bag',
                                  ),
                                ),
                              );
                            },
                            onRemove: () {
                              setState(() {
                                products.remove(product);
                              });
                            },
                          );
                        },
                        childCount: filteredProducts.length,
                      ),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 430,
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: 25),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        backgroundColor: background,
        selectedItemColor: darkGreen,
        unselectedItemColor: Colors.grey.shade700,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.eco_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


class WishlistProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onMoveToBag;
  final VoidCallback onRemove;

  const WishlistProductCard({
    super.key,
    required this.product,
    required this.onMoveToBag,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    const darkGreen = Color(0xFF063D2D);

    final bool available = product['available'];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFECEDE6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // PRODUCT IMAGE
          Expanded(
            flex: 6,
            child: Stack(
              fit: StackFit.expand,
              children: [

                Image.asset(
                  product['image'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFE9E8DE),
                      child: const Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 45,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  },
                ),

                // CONDITION LABEL
                if (product['condition'] != '')
                  Positioned(
                    top: 10,
                    left: 10,
                    child: _tag(product['condition']),
                  ),

                // SIZE LABEL
                Positioned(
                  top: product['condition'] != '' ? 42 : 10,
                  left: 10,
                  child: _tag('Size ${product['size']}',
                      green: true),
                ),

                // FAVORITE BUTTON
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: const CircleAvatar(
                      radius: 17,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.favorite,
                        color: darkGreen,
                        size: 19,
                      ),
                    ),
                  ),
                ),

                // SOLD OUT OVERLAY
                if (!available)
                  Container(
                    color: Colors.black.withValues(alpha: 0.40),
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '🔒 Sold Out',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              backgroundColor: Colors.white,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Held by buyer',
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // PRODUCT DETAILS
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    product['seller'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    product['name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      Text(
                        'NPR ${product['price']}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),

                      if (product['oldPrice'] != '')
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'NPR ${product['oldPrice']}',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const Spacer(),

                  // MOVE TO BAG BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton.icon(
                      onPressed: available ? onMoveToBag : null,
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        size: 16,
                      ),
                      label: Text(
                        available ? 'Move to Bag' : 'Unavailable',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: darkGreen,
                        disabledBackgroundColor:
                        const Color(0xFFE9EAE3),
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.grey,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(String text, {bool green = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: green
            ? const Color(0xFF145D43)
            : const Color(0xFFF5F2E6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: green ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
