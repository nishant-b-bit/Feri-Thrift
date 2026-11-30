
import 'package:flutter/material.dart';

class AdminUserDetailsScreen extends StatefulWidget {
  final Map<String, String> user;
  final VoidCallback onUserUpdated;

  const AdminUserDetailsScreen({
    super.key,
    required this.user,
    required this.onUserUpdated,
  });

  @override
  State<AdminUserDetailsScreen> createState() =>
      _AdminUserDetailsScreenState();
}

class _AdminUserDetailsScreenState
    extends State<AdminUserDetailsScreen> {

  final Color primary = const Color(0xFF073D2E);
  final Color background = const Color(0xFFFAFAF3);
  final Color cardColor = const Color(0xFFF2F3EA);

  bool get isBanned =>
      widget.user["status"] == "Banned";

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showBanDialog() {
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: Text(
            isBanned ? "Unban User" : "Ban User",
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isBanned
                    ? "Do you want to restore this user's account?"
                    : "Are you sure you want to ban this user?",
              ),

              const SizedBox(height: 15),

              if (!isBanned)
                TextField(
                  controller: reasonController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Enter ban reason",
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                isBanned ? primary : Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (!isBanned &&
                    reasonController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Please enter a ban reason.",
                      ),
                    ),
                  );
                  return;
                }

                setState(() {
                  if (isBanned) {
                    widget.user["status"] = "Active";
                    widget.user["banReason"] = "";
                  } else {
                    widget.user["status"] = "Banned";
                    widget.user["banReason"] =
                        reasonController.text.trim();
                  }
                });

                widget.onUserUpdated();

                Navigator.pop(dialogContext);
              },
              child: Text(
                isBanned ? "Unban" : "Confirm Ban",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: primary,
        title: const Text("User Details"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // USER PROFILE

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: const Color(0xFFE5E8DE),
                    child: Icon(
                      Icons.person,
                      size: 45,
                      color: primary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    widget.user["name"] ?? "Unknown User",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    widget.user["username"] ?? "",
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: isBanned
                          ? Colors.red.shade100
                          : Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.user["status"] ?? "Unknown",
                      style: TextStyle(
                        color: isBanned
                            ? Colors.red
                            : primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Account Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  detailRow(
                    "Full Name",
                    widget.user["name"] ?? "-",
                  ),

                  const Divider(),

                  detailRow(
                    "Username",
                    widget.user["username"] ?? "-",
                  ),

                  const Divider(),

                  detailRow(
                    "Account Role",
                    widget.user["role"] ?? "-",
                  ),

                  const Divider(),

                  detailRow(
                    "Account Status",
                    widget.user["status"] ?? "-",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Moderation",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.orange,
                    size: 30,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Reported User",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Review reported behavior before taking "
                        "any moderation action.",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 15),

                  if (widget.user["banReason"] != null &&
                      widget.user["banReason"]!.isNotEmpty)
                    Text(
                      "Ban reason: ${widget.user["banReason"]}",
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: showBanDialog,
                icon: Icon(
                  isBanned
                      ? Icons.lock_open
                      : Icons.block,
                ),
                label: Text(
                  isBanned ? "Unban User" : "Ban User",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  isBanned ? primary : Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
