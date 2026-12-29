import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/view/dashboard/seller/seller_dashboard_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Color green = AppColors.primaryLight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBg,

      appBar: AppBar(
        backgroundColor: AppColors.homeBg,
        elevation: 0,
        title: Row(
          children: [
            Image.asset(
              'assets/image/img.png',
              height: 35,
              width: 35,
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
            icon: const Icon(Icons.storefront_outlined, color: Colors.black),
            tooltip: 'Seller Hub',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SellerDashboardScreen(),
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

              TextField(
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
                      'Vintage Denim Jacket',
                      'NPR 3,850',
                      Colors.brown.shade200,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      'Oversized Graphic Tee',
                      'NPR 1,200',
                      Colors.grey.shade800,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: product(
                      'Heavyweight Fleece',
                      'NPR 2,400',
                      Colors.brown.shade100,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      'Straight Fit Jeans',
                      'NPR 2,900',
                      Colors.blueGrey.shade300,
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
                      'Nike Dunk Low',
                      'NPR 4,750',
                      Colors.green.shade100,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: product(
                      'Utility Overshirt',
                      'NPR 2,850',
                      Colors.green.shade300,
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

              seller('Retro Nepal'),
              seller('Vintage Pochha Vault'),
              seller('Thrift Club Kathmandu'),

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
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SellerDashboardScreen(),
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
            icon: Icon(Icons.storefront_outlined),
            label: 'Seller Hub',
          ),
        ],
      ),
    );
  }

  Widget category(IconData icon, String name) {
    return Expanded(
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
    );
  }

  Widget product(String name, String price, Color imageColor) {
    return Container(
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
            child: const Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.checkroom,
                    size: 60,
                    color: Colors.white70,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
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
    );
  }

  Widget seller(String name) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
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
            onPressed: () {},
            child: const Text('Follow'),
          ),
        ],
      ),
    );
  }
}
