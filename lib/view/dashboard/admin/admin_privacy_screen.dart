
import 'package:flutter/material.dart';
import '../../../widgets/feri_widgets.dart';

class AdminPrivacyScreen extends StatelessWidget {
  const AdminPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: AppBar(
        backgroundColor: FeriColors.background,
        foregroundColor: FeriColors.primary,
        elevation: 0,
        title: const Text("Privacy Protection"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Marketplace Privacy",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: FeriColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Monitor the privacy protection policies applied across the Feri marketplace.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 20),
          FeriActionTile(
            icon: Icons.phone_outlined,
            title: "Phone Number Protection",
            subtitle: "Personal phone numbers are hidden from public profiles.",
          ),
          FeriActionTile(
            icon: Icons.location_on_outlined,
            title: "Address Protection",
            subtitle: "Residential addresses are not publicly displayed.",
          ),
          FeriActionTile(
            icon: Icons.email_outlined,
            title: "Email Protection",
            subtitle: "Personal email addresses are kept private.",
          ),
          FeriActionTile(
            icon: Icons.security_outlined,
            title: "Personal Data Security",
            subtitle: "Access to sensitive information is restricted to authorized personnel.",
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: FeriColors.cardColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shield_outlined, color: FeriColors.primary),
                    SizedBox(width: 10),
                    Text(
                      "Privacy Policy",
                      style: TextStyle(fontWeight: FontWeight.bold, color: FeriColors.primary),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "Feri protects personal contact and residential information from unauthorized public access. Delivery information should only be available to authorized parties when required for an order.",
                  style: TextStyle(fontSize: 13, height: 1.4, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
