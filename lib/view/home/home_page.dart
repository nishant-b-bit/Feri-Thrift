import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/view/home/categories_screen.dart';
import 'package:feri_thrift/view/home/seller_info_screen.dart';
import 'package:feri_thrift/view/buyer/search_page.dart';
import 'package:feri_thrift/view/product_details/product_detail_screen.dart';
import 'package:feri_thrift/view/profile/notifications_screen.dart';
import 'package:feri_thrift/view/profile/settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color green = AppColors.primaryLight;

  final Set<String> _favoriteProductIds = {};
  final Set<String> _followedSellerIds = {};

  void _toggleFavorite(String productId, String productName) {
    setState(() {
      if (_favoriteProductIds.contains(productId)) {
        _favoriteProductIds.remove(productId);
      } else {
        _favoriteProductIds.add(productId);
      }
    });

    final isFav = _favoriteProductIds.contains(productId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFav
              ? 'Saved "$productName" to your favorites!'
              : 'Removed "$productName" from your favorites.',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleFollow(String sellerId, String sellerName) {
    setState(() {
      if (_followedSellerIds.contains(sellerId)) {
        _followedSellerIds.remove(sellerId);
      } else {
        _followedSellerIds.add(sellerId);
      }
    });

    final isFollowing = _followedSellerIds.contains(sellerId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFollowing
              ? 'You are now following $sellerName!'
              : 'You unfollowed $sellerName.',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBg,
      appBar: AppBar(
        backgroundColor: AppColors.homeBg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          tooltip: 'Back',
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              // Fallback to Home if there is no back history
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset(
              'assets/image/img.png',
              height: 35,
              width: 35,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.checkroom,
                  size: 32,
                  color: AppColors.primaryLight,
                );
              },
            ),
            const SizedBox(width: 8),
            const Text(
              'Feri Thrift',
              style: TextStyle(
                color: AppColors.primaryLight,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchPage(),
                    ),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search clothes, brands and styles...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: const Icon(Icons.tune),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Container(
                height: 160,
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage('assets/image/img_1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SAVE THE PLANET',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Give Clothes a\nSecond Life.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Discover pre-loved fashion and give it a new home.',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    Spacer(),
                    Text(
                      'Explore Collection  →',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Shop by Category',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  category(Icons.checkroom, 'Men'),
                  category(Icons.woman, 'Women'),
                  category(Icons.shopping_bag, 'Unisex'),
                  category(Icons.snowshoeing, 'Shoes'),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Trending Now',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: product(
                      id: 'vintage-denim-jacket',
                      name: 'Vintage Denim Jacket',
                      price: 'NPR 3,850',
                      imageColor: Colors.brown.shade200,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      id: 'oversized-graphic-tee',
                      name: 'Oversized Graphic Tee',
                      price: 'NPR 1,200',
                      imageColor: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: product(
                      id: 'heavyweight-fleece',
                      name: 'Heavyweight Fleece',
                      price: 'NPR 2,400',
                      imageColor: Colors.brown.shade100,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      id: 'straight-fit-jeans',
                      name: 'Straight Fit Jeans',
                      price: 'NPR 2,900',
                      imageColor: Colors.blueGrey.shade300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'New Arrivals',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: product(
                      id: 'nike-dunk-low',
                      name: 'Nike Dunk Low',
                      price: 'NPR 4,750',
                      imageColor: Colors.green.shade100,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      id: 'utility-overshirt',
                      name: 'Utility Overshirt',
                      price: 'NPR 2,850',
                      imageColor: Colors.green.shade300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Featured Sellers',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              seller(id: 'retro-nepal', name: 'Retro Nepal'),
              seller(id: 'vintage-pochha-vault', name: 'Vintage Pochha Vault'),
              seller(id: 'thrift-club-kathmandu', name: 'Thrift Club Kathmandu'),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CategoriesScreen(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SearchPage(),
              ),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingsPage(),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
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

  Widget category(IconData icon, String name) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CategoriesScreen(initialCategory: name),
            ),
          );
        },
        child: Column(
          children: [
            Container(
              height: 60,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(icon, size: 28, color: green),
              ),
            ),
            const SizedBox(height: 5),
            Text(name, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget product({
    required String id,
    required String name,
    required String price,
    required Color imageColor,
  }) {
    final isFav = _favoriteProductIds.contains(id);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              productId: id,
              title: name,
              price: price,
              imageColor: imageColor,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: imageColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.checkroom,
                      size: 60,
                      color: Colors.white70,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _toggleFavorite(id, name),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    price,
                    style: const TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget seller({
    required String id,
    required String name,
  }) {
    final isFollowing = _followedSellerIds.contains(id);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SellerInfoScreen(
                  sellerId: id,
                  sellerName: name,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.sageCard,
                  child: Icon(Icons.store, color: AppColors.primaryLight),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                OutlinedButton(
                  onPressed: () => _toggleFollow(id, name),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: isFollowing ? AppColors.sageCard : Colors.transparent,
                    side: BorderSide(
                      color: isFollowing ? AppColors.primaryLight : Colors.grey.shade400,
                    ),
                  ),
                  child: Text(
                    isFollowing ? 'Following' : 'Follow',
                    style: TextStyle(
                      color: isFollowing ? AppColors.primaryLight : Colors.black87,
                      fontWeight: isFollowing ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
