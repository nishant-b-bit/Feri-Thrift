
import 'package:flutter/material.dart';
import '../../../widgets/feri_widgets.dart';

class AdminActionLogsScreen extends StatefulWidget {
  const AdminActionLogsScreen({super.key});

  @override
  State<AdminActionLogsScreen> createState() =>
      _AdminActionLogsScreenState();
}

class _AdminActionLogsScreenState extends State<AdminActionLogsScreen> {
  final Color primary = FeriColors.primary;
  final Color background = FeriColors.background;
  final Color cardColor = FeriColors.cardColor;

  final TextEditingController searchController =
  TextEditingController();

  String selectedFilter = "All";

  final List<String> filters = [
    "All",
    "Listings",
    "Reports",
    "Users",
    "Verification",
    "Settings",
  ];

  final List<Map<String, dynamic>> logs = [
    {
      "title": "Product Removed",
      "admin": "Chinu Rai",
      "username": "@chinu_admin",
      "date": "Dec 11, 2026",
      "time": "10:45 AM",
      "type": "Listings",
      "description": "Removed a prohibited product listing.",
      "target": "Vintage Replica Watch",
      "reason": "Violation of marketplace listing policies.",
      "icon": Icons.delete_outline,
    },
    {
      "title": "Report Resolved",
      "admin": "Chinu Rai",
      "username": "@chinu_admin",
      "date": "Dec 11, 2026",
      "time": "09:30 AM",
      "type": "Reports",
      "description": "Resolved a reported listing.",
      "target": "Report ID: RPT-001",
      "reason": "The reported listing was reviewed and appropriate action was taken.",
      "icon": Icons.flag_outlined,
    },
    {
      "title": "Seller Suspended",
      "admin": "Nishant Budha",
      "username": "@nishant_admin",
      "date": "Dec 10, 2026",
      "time": "04:15 PM",
      "type": "Users",
      "description": "Suspended a seller account following a review.",
      "target": "Seller: @fake_store",
      "reason": "Repeated violations of marketplace policies.",
      "icon": Icons.person_off_outlined,
    },
    {
      "title": "Seller Verified",
      "admin": "Chinu Rai",
      "username": "@chinu_admin",
      "date": "Dec 10, 2026",
      "time": "11:20 AM",
      "type": "Verification",
      "description": "Approved a seller identity verification request.",
      "target": "Seller: @pemba_ktm",
      "reason": "Identity documents successfully reviewed.",
      "icon": Icons.verified_user_outlined,
    },
    {
      "title": "Listing Deactivated",
      "admin": "Nishant Budha",
      "username": "@nishant_admin",
      "date": "Dec 09, 2026",
      "time": "02:40 PM",
      "type": "Listings",
      "description": "Temporarily deactivated a marketplace listing.",
      "target": "Product: Nike Air Max",
      "reason": "Listing requires further review.",
      "icon": Icons.pause_circle_outline,
    },
    {
      "title": "Privacy Settings Updated",
      "admin": "Chinu Rai",
      "username": "@chinu_admin",
      "date": "Dec 09, 2026",
      "time": "10:10 AM",
      "type": "Settings",
      "description": "Updated marketplace privacy settings.",
      "target": "Privacy Protection",
      "reason": "Updated visibility controls for user contact information.",
      "icon": Icons.shield_outlined,
    },
    {
      "title": "Report Rejected",
      "admin": "Nishant Budha",
      "username": "@nishant_admin",
      "date": "Dec 08, 2026",
      "time": "03:25 PM",
      "type": "Reports",
      "description": "Reviewed and rejected an invalid report.",
      "target": "Report ID: RPT-002",
      "reason": "The reported listing did not violate marketplace policies.",
      "icon": Icons.report_gmailerrorred_outlined,
    },
    {
      "title": "Seller Verified",
      "admin": "Chinu Rai",
      "username": "@chinu_admin",
      "date": "Dec 07, 2026",
      "time": "01:15 PM",
      "type": "Verification",
      "description": "Approved a seller verification request.",
      "target": "Seller: @salina_ktm",
      "reason": "Identity documents successfully reviewed.",
      "icon": Icons.verified_user_outlined,
    },
  ];

  List<Map<String, dynamic>> get filteredLogs {
    return logs.where((log) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          log["title"].toString().toLowerCase().contains(query) ||
              log["admin"].toString().toLowerCase().contains(query) ||
              log["username"].toString().toLowerCase().contains(query) ||
              log["description"].toString().toLowerCase().contains(query) ||
              log["target"].toString().toLowerCase().contains(query);

      final matchesFilter =
          selectedFilter == "All" || log["type"] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Color getTypeColor(String type) {
    switch (type) {
      case "Listings":
        return const Color(0xFF287A59);
      case "Reports":
        return const Color(0xFFC27A25);
      case "Users":
        return const Color(0xFFB84B4B);
      case "Verification":
        return const Color(0xFF4776A8);
      case "Settings":
        return const Color(0xFF7862A6);
      default:
        return primary;
    }
  }

  IconData getTypeIcon(String type) {
    switch (type) {
      case "Listings":
        return Icons.inventory_2_outlined;
      case "Reports":
        return Icons.flag_outlined;
      case "Users":
        return Icons.people_outline;
      case "Verification":
        return Icons.verified_user_outlined;
      case "Settings":
        return Icons.settings_outlined;
      default:
        return Icons.history;
    }
  }

  Widget header() {
    return FeriHeader(
      title: "Admin Action Logs",
      onBackPressed: () => Navigator.pop(context),
      actions: [
        IconButton(
          onPressed: () {
            setState(() {
              searchController.clear();
              selectedFilter = "All";
            });
          },
          icon: const Icon(Icons.refresh, color: FeriColors.primary),
        ),
      ],
    );
  }

  Widget overviewCard() {
    final listingCount =
        logs.where((log) => log["type"] == "Listings").length;

    final reportCount =
        logs.where((log) => log["type"] == "Reports").length;

    final userCount =
        logs.where((log) => log["type"] == "Users").length;

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Activity Overview",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              overviewItem(
                logs.length.toString(),
                "Total Actions",
                Icons.history,
              ),
              overviewItem(
                listingCount.toString(),
                "Listings",
                Icons.inventory_2_outlined,
              ),
            ],
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              overviewItem(
                reportCount.toString(),
                "Reports",
                Icons.flag_outlined,
              ),
              overviewItem(
                userCount.toString(),
                "User Actions",
                Icons.people_outline,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget overviewItem(
      String value,
      String label,
      IconData icon,
      ) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: primary, size: 23),
          const SizedBox(width: 9),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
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
          hintText: "Search activities or administrators...",
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget filterSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final selected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(filter),
              selected: selected,
              onSelected: (_) {
                setState(() {
                  selectedFilter = filter;
                });
              },
              selectedColor: primary,
              backgroundColor: cardColor,
              labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontSize: 12,
              ),
              side: BorderSide.none,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget activityCard(Map<String, dynamic> log) {
    final color = getTypeColor(log["type"]);

    return InkWell(
      onTap: () => showLogDetails(log),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                log["icon"] as IconData,
                color: color,
                size: 23,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          log["title"],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade500,
                        size: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    log["description"],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Admin: ${log["admin"]}",
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 12,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "${log["date"]} • ${log["time"]}",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        log["type"],
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showLogDetails(Map<String, dynamic> log) {
    final color = getTypeColor(log["type"]);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text(
            "Activity Details",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 65,
                  width: 65,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    log["icon"] as IconData,
                    color: color,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  log["title"],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  log["type"],
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const Divider(height: 30),
                detailRow("Administrator", log["admin"]),
                detailRow("Username", log["username"]),
                detailRow("Date", log["date"]),
                detailRow("Time", log["time"]),
                detailRow("Action", log["title"]),
                detailRow("Target", log["target"]),
                const SizedBox(height: 15),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Description",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primary,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    log["description"],
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                const SizedBox(height: 15),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Reason / Additional Information",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primary,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    log["reason"],
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                "Close",
                style: TextStyle(color: primary),
              ),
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
                color: Colors.grey,
                fontSize: 12,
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

  Widget emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50),
        child: Column(
          children: [
            Icon(
              Icons.history,
              size: 55,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 12),
            const Text(
              "No activities found",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Try changing your search or filter.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayedLogs = filteredLogs;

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
                    overviewCard(),
                    const SizedBox(height: 22),
                    searchBar(),
                    const SizedBox(height: 18),
                    const Text(
                      "Filter Activities",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    filterSection(),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recent Activities",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${displayedLogs.length} records",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    if (displayedLogs.isEmpty)
                      emptyState()
                    else
                      ...displayedLogs.map(activityCard),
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
