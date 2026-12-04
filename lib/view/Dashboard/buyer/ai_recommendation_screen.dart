import 'package:flutter/material.dart';

class AiRecommendationScreen extends StatefulWidget {
  const AiRecommendationScreen({super.key});

  @override
  State<AiRecommendationScreen> createState() => _AiRecommendationScreenState();
}

class _AiRecommendationScreenState extends State<AiRecommendationScreen> {
  final Color green = const Color(0xFF15583F);
  final Color background = const Color(0xFFFAFAF3);
  final Color textDark = const Color(0xFF171717);
  final Color grey = const Color(0xFF60717A);

  // AI STATE
  bool isAiThinking = false;
  bool isAiActive = false;
  String aiInsight = "Tap the ✨ AI button on any item. I'll learn your size, style, and budget to find your perfect match.";

  // AI Memory
  String? preferredSize;
  double? maxPrice;
  String? preferredCategory;

  // Full Database
  final List<Map<String, dynamic>> database = [
    {'id': 1, 'brand': 'CARHARTT', 'name': 'Vintage Detroit Jacket', 'price': 3500.0, 'size': 'S', 'category': 'Jacket', 'img': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400', 'tag': 'Like New'},
    {'id': 2, 'brand': 'NIKE', 'name': 'Dunk Low Vintage', 'price': 7500.0, 'size': 'M', 'category': 'Shoes', 'img': 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=400', 'tag': 'Gently Worn'},
    {'id': 3, 'brand': 'LEVI\'S', 'name': 'Straight Raw Denim', 'price': 2900.0, 'size': 'M', 'category': 'Pants', 'img': 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400', 'tag': 'Excellent'},
    {'id': 4, 'brand': 'CHAMPION', 'name': 'Oatmeal Hoodie', 'price': 2400.0, 'size': 'S', 'category': 'Hoodie', 'img': 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400', 'tag': 'Pristine'},
    {'id': 5, 'brand': 'LL BEAN', 'name': 'Olive Utility Jacket', 'price': 1850.0, 'size': 'S', 'category': 'Jacket', 'img': 'https://images.unsplash.com/photo-1596755094514-f87e32f85e2c?w=400', 'tag': 'Like New'},
    {'id': 6, 'brand': 'RALPH LAUREN', 'name': 'Vintage Denim Jacket', 'price': 3800.0, 'size': 'S', 'category': 'Jacket', 'img': 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400', 'tag': 'Good Cond.'},
  ];

  List<Map<String, dynamic>> displayedProducts = [];

  @override
  void initState() {
    super.initState();
    displayedProducts = List.from(database);
  }

  // --- THE "SMART" AI LOGIC WITH ANIMATION ---
  void _userLikedItem(Map<String, dynamic> item) async {
    setState(() {
      isAiThinking = true;
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      isAiThinking = false;
      isAiActive = true;

      preferredSize = item['size'];
      maxPrice = (item['price'] as double) + 500.0;
      preferredCategory = item['category'];

      aiInsight = "I noticed you love **${item['brand']} ${item['category']}s** in **Size $preferredSize**. Here are similar items under **Rs. $maxPrice** that match your vibe.";

      displayedProducts = database.where((p) {
        bool matchesCategory = p['category'] == preferredCategory;
        bool matchesSize = p['size'] == preferredSize;
        bool matchesPrice = (p['price'] as double) <= maxPrice!;
        return matchesCategory && matchesSize && matchesPrice;
      }).toList();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.white, size: 20),
            SizedBox(width: 10),
            Text('Match found! I found your style.'),
          ],
        ),
        backgroundColor: green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _removeRecommendation(int id) {
    setState(() {
      displayedProducts.removeWhere((item) => item['id'] == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Got it. I won\'t show you this again.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        title: Row(
          children: [
            Text('Feri ', style: TextStyle(color: green, fontWeight: FontWeight.bold, fontSize: 20)),
            Text('AI', style: TextStyle(color: textDark, fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(6)),
              child: const Text('BETA', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
            )
          ],
        ),
        actions: [
          if (isAiActive)
            IconButton(
              icon: Icon(Icons.refresh, color: green),
              tooltip: 'Reset AI',
              onPressed: () {
                setState(() {
                  isAiActive = false;
                  isAiThinking = false;
                  aiInsight = "Tap the ✨ AI button on any item. I'll learn your size, style, and budget to find your perfect match.";
                  displayedProducts = List.from(database);
                });
              },
            )
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- AI INSIGHT CARD ---
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: isAiActive
                    ? LinearGradient(colors: [green.withOpacity(0.9), const Color(0xFF0D3B29)], begin: Alignment.topLeft, end: Alignment.bottomRight)
                    : null,
                color: isAiActive ? null : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: isAiActive ? green.withOpacity(0.3) : Colors.black.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      isAiThinking
                          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                          : Icon(Icons.auto_awesome, color: isAiActive ? Colors.white : green, size: 26),
                      const SizedBox(width: 12),
                      Text(
                        isAiThinking ? 'AI is analyzing your style...' : (isAiActive ? 'AI Stylist Insight' : 'Your Personal AI Stylist'),
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isAiActive ? Colors.white : textDark
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isAiThinking ? "Scanning brand, size, and price range..." : aiInsight,
                    style: TextStyle(
                      color: isAiActive ? Colors.white.withOpacity(0.9) : grey,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            // --- HEADER FOR GRID ---
            if (isAiActive && !isAiThinking)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Text(
                  'Curated for You',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textDark),
                ),
              ),

            // --- PRODUCT GRID ---
            Expanded(
              child: isAiThinking
                  ? const Center(child: Text("Finding matches...", style: TextStyle(color: Colors.grey)))
                  : displayedProducts.isEmpty
                  ? Center(child: Text("No matches found for your taste yet.", style: TextStyle(color: grey)))
                  : AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: GridView.builder(
                  key: ValueKey(displayedProducts.length),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.55,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: displayedProducts.length,
                  itemBuilder: (context, index) {
                    return _buildProductCard(displayedProducts[index], index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> p, int index) {
    int matchScore = isAiActive ? 95 + (index % 5) : 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(p['img'], width: double.infinity, fit: BoxFit.cover),
                ),
                // AI Match Score Badge
                if (isAiActive)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: green,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: green.withOpacity(0.4), blurRadius: 4)],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.auto_awesome, color: Colors.white, size: 10),
                          const SizedBox(width: 4),
                          Text('$matchScore% Match', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                // Size Badge
                Positioned(
                  bottom: 8, left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(color: Colors.black.withOpacity(0.6), borderRadius: BorderRadius.circular(8)),
                    child: Text('Size ${p['size']}', style: const TextStyle(color: Colors.white, fontSize: 9)),
                  ),
                ),
                // Not Interested Button
                Positioned(
                  top: 4, right: 4,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white, size: 16),
                    style: IconButton.styleFrom(backgroundColor: Colors.black.withOpacity(0.3), padding: EdgeInsets.zero, minimumSize: const Size(26, 26)),
                    onPressed: () => _removeRecommendation(p['id']),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p['brand'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: grey)),
                const SizedBox(height: 2),
                Text(p['name'], maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: textDark)),
                const SizedBox(height: 6),
                Text('NPR ${p['price'].toStringAsFixed(0)}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: green)),
                const SizedBox(height: 8),

                // --- UPDATED AI BUTTONS HERE ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // AI Match Button
                    GestureDetector(
                      onTap: () => _userLikedItem(p),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: green.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.auto_awesome, color: green, size: 14),
                            const SizedBox(width: 4),
                            Text('AI Match', style: TextStyle(color: green, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    // Buy Button
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(20)),
                        child: const Text('Buy', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}