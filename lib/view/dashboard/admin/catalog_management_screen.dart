
import 'package:flutter/material.dart';
import '../../../widgets/feri_widgets.dart';

class CatalogManagementScreen extends StatefulWidget {
  const CatalogManagementScreen({super.key});

  @override
  State<CatalogManagementScreen> createState() =>
      _CatalogManagementScreenState();
}

class _CatalogManagementScreenState
    extends State<CatalogManagementScreen> {
  final Color primary = FeriColors.primary;
  final Color background = FeriColors.background;
  final Color cardColor = FeriColors.cardColor;

  final TextEditingController searchController =
  TextEditingController();

  String selectedStatus = "All";
  String selectedCategory = "All";

  final List<String> statuses = [
    "All",
    "Active",
    "Pending",
    "Inactive",
  ];

  final List<String> categories = [
    "All",
    "Clothing",
    "Shoes",
    "Accessories",
    "Electronics",
  ];

  final List<Map<String, dynamic>> products = [
    {
      "name": "Vintage Denim Jacket",
      "seller": "ram_thrift",
      "category": "Clothing",
      "price": 1800.0,
      "status": "Active",
      "description": "Classic vintage denim jacket in good condition.",
      "condition": "Good",
      "date": "10 Dec 2026",
      "icon": Icons.checkroom,
    },
    {
      "name": "Nike Air Force 1",
      "seller": "pemba_ktm",
      "category": "Shoes",
      "price": 2500.0,
      "status": "Pending",
      "description": "Pre-loved Nike sneakers.",
      "condition": "Very Good",
      "date": "10 Dec 2026",
      "icon": Icons.shopping_bag_outlined,
    },
    {
      "name": "Leather Shoulder Bag",
      "seller": "salina_store",
      "category": "Accessories",
      "price": 1200.0,
      "status": "Active",
      "description": "Brown vintage-style shoulder bag.",
      "condition": "Good",
      "date": "09 Dec 2026",
      "icon": Icons.shopping_bag_outlined,
    },
    {
      "name": "Sony Headphones",
      "seller": "biraj_thrift",
      "category": "Electronics",
      "price": 3200.0,
      "status": "Inactive",
      "description": "Used wireless headphones.",
      "condition": "Fair",
      "date": "08 Dec 2026",
      "icon": Icons.headphones_outlined,
    },
    {
      "name": "Oversized Hoodie",
      "seller": "chinu_closet",
      "category": "Clothing",
      "price": 950.0,
      "status": "Active",
      "description": "Comfortable oversized cotton hoodie.",
      "condition": "Very Good",
      "date": "07 Dec 2026",
      "icon": Icons.checkroom,
    },
    {
      "name": "Vintage Sneakers",
      "seller": "rojan_shop",
      "category": "Shoes",
      "price": 1600.0,
      "status": "Pending",
      "description": "Pre-loved casual sneakers.",
      "condition": "Good",
      "date": "06 Dec 2026",
      "icon": Icons.directions_walk,
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    return products.where((product) {
      final search = searchController.text.toLowerCase();

      final matchesSearch =
          product["name"].toString().toLowerCase().contains(search) ||
              product["seller"].toString().toLowerCase().contains(search);

      final matchesStatus = selectedStatus == "All" ||
          product["status"] == selectedStatus;

      final matchesCategory = selectedCategory == "All" ||
          product["category"] == selectedCategory;

      return matchesSearch && matchesStatus && matchesCategory;
    }).toList();
  }

  int countStatus(String status) {
    if (status == "All") return products.length;

    return products
        .where((product) => product["status"] == status)
        .length;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }


  Widget header() {
    return FeriHeader(
      title: "Catalog Management",
      onBackPressed: () => Navigator.pop(context),
      actions: [
        IconButton(
          onPressed: () => setState(() {}),
          icon: const Icon(Icons.refresh, color: FeriColors.primary),
        ),
      ],
    );
  }


  Widget statCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: primary, size: 22),
            const SizedBox(height: 7),
            Text(
              value,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }


  Widget statisticsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Marketplace Listings",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            statCard(
              "Total",
              products.length.toString(),
              Icons.inventory_2_outlined,
            ),
            const SizedBox(width: 8),
            statCard(
              "Active",
              countStatus("Active").toString(),
              Icons.check_circle_outline,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            statCard(
              "Pending",
              countStatus("Pending").toString(),
              Icons.pending_actions,
            ),
            const SizedBox(width: 8),
            statCard(
              "Inactive",
              countStatus("Inactive").toString(),
              Icons.pause_circle_outline,
            ),
          ],
        ),
      ],
    );
  }


  Widget searchBar() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: TextField(
        controller: searchController,
        onChanged: (_) => setState(() {}),
        decoration: const InputDecoration(
          hintText: "Search products or sellers...",
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }


  Widget statusFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: statuses.map((status) {
          final selected = selectedStatus == status;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(status),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  selectedStatus = status;
                });
              },
              selectedColor: primary,
              backgroundColor: cardColor,
              labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              side: BorderSide.none,
            ),
          );
        }).toList(),
      ),
    );
  }


  Widget categoryFilter() {
    return DropdownButtonFormField<String>(
      initialValue: selectedCategory,
      decoration: InputDecoration(
        labelText: "Category",
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      items: categories.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedCategory = value!;
        });
      },
    );
  }


  Widget statusBadge(String status) {
    Color color;

    switch (status) {
      case "Active":
        color = const Color(0xFF26734D);
        break;
      case "Pending":
        color = const Color(0xFFB7791F);
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }


  Widget productCard(Map<String, dynamic> product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4E8DD),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  product["icon"] as IconData,
                  size: 30,
                  color: primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product["name"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "@${product["seller"]}",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "NPR ${product["price"].toStringAsFixed(0)}",
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              FeriStatusBadge(status: product["status"]),
            ],
          ),

          const Divider(height: 24),

          Row(
            children: [
              Expanded(
                child: Text(
                  product["category"],
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              TextButton(
                onPressed: () => showProductDetails(product),
                child: Text(
                  "View Details",
                  style: TextStyle(color: primary),
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  if (value == "toggle") {
                    toggleStatus(product);
                  } else if (value == "remove") {
                    confirmRemoval(product);
                  } else if (value == "details") {
                    showProductDetails(product);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: "details",
                    child: Text("View Details"),
                  ),
                  PopupMenuItem(
                    value: "toggle",
                    child: Text(
                      product["status"] == "Active"
                          ? "Deactivate Listing"
                          : "Activate Listing",
                    ),
                  ),
                  const PopupMenuItem(
                    value: "remove",
                    child: Text(
                      "Remove Listing",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }


  void showProductDetails(Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text("Product Details"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      product["icon"] as IconData,
                      size: 45,
                      color: primary,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                detailRow("Product", product["name"]),
                detailRow("Seller", "@${product["seller"]}"),
                detailRow("Category", product["category"]),
                detailRow(
                  "Price",
                  "NPR ${product["price"].toStringAsFixed(0)}",
                ),
                detailRow("Condition", product["condition"]),
                detailRow("Listed Date", product["date"]),
                detailRow("Status", product["status"]),
                const Divider(height: 25),
                const Text(
                  "Description",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(product["description"]),
                const SizedBox(height: 12),
                const Text(
                  "Demo product information. Actual listing details "
                      "will be loaded from the marketplace database later.",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text("Close", style: TextStyle(color: primary)),
            ),
          ],
        );
      },
    );
  }


  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }


  void toggleStatus(Map<String, dynamic> product) {
    setState(() {
      product["status"] =
      product["status"] == "Active" ? "Inactive" : "Active";
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          product["status"] == "Active"
              ? "Listing activated successfully."
              : "Listing deactivated successfully.",
        ),
      ),
    );
  }


  void confirmRemoval(Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text("Remove Listing?"),
          content: Text(
            'Are you sure you want to remove "${product["name"]}" '
                "from the marketplace?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  products.remove(product);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Listing removed successfully (demo)."),
                  ),
                );
              },
              child: const Text("Remove"),
            ),
          ],
        );
      },
    );
  }


  Widget emptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 55,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            const Text(
              "No listings found",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Try changing your search or filters.",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayedProducts = filteredProducts;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              child: header(),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    statisticsSection(),
                    const SizedBox(height: 22),

                    searchBar(),
                    const SizedBox(height: 16),

                    const Text(
                      "Listing Status",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    statusFilters(),
                    const SizedBox(height: 16),

                    categoryFilter(),
                    const SizedBox(height: 22),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "All Listings",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${displayedProducts.length} results",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    if (displayedProducts.isEmpty)
                      emptyState()
                    else
                      ...displayedProducts.map(productCard),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
