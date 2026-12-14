
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CommissionSettingsScreen extends StatefulWidget {
  const CommissionSettingsScreen({super.key});

  @override
  State<CommissionSettingsScreen> createState() =>
      _CommissionSettingsScreenState();
}

class _CommissionSettingsScreenState
    extends State<CommissionSettingsScreen> {
  final Color primary = const Color(0xFF073D2E);
  final Color background = const Color(0xFFFAFAF3);
  final Color cardColor = const Color(0xFFF2F3EA);

  final TextEditingController commissionController =
  TextEditingController(text: "5");

  final TextEditingController priceController =
  TextEditingController(text: "1000");

  double currentCommission = 5.0;
  double previousCommission = 4.0;

  double get enteredCommission =>
      double.tryParse(commissionController.text) ?? 0;

  double get productPrice =>
      double.tryParse(priceController.text) ?? 0;

  double get commissionAmount =>
      productPrice * enteredCommission / 100;

  double get sellerReceives =>
      productPrice - commissionAmount;

  bool get hasUnsavedChanges =>
      enteredCommission != currentCommission;

  @override
  void dispose() {
    commissionController.dispose();
    priceController.dispose();
    super.dispose();
  }

  Widget header() {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        const Expanded(
          child: Text(
            "Commission Settings",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget currentRateCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                color: Colors.white70,
                size: 22,
              ),
              SizedBox(width: 9),
              Text(
                "Current Commission Rate",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            "${currentCommission.toStringAsFixed(1)}%",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Applied to completed transactions",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget previousRateCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE5E8DE),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.history,
              color: primary,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Previous Commission Rate",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Last saved commission percentage",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "${previousCommission.toStringAsFixed(1)}%",
            style: TextStyle(
              color: primary,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget commissionEditor() {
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
            "Set Commission Percentage",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Enter the percentage Feri Thrift will charge sellers "
                "for each completed transaction.",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 17),
          TextField(
            controller: commissionController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'^\d*\.?\d{0,2}'),
              ),
            ],
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: "Commission Rate",
              suffixText: "%",
              filled: true,
              fillColor: background,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Allowed range: 0% to 100%",
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [3, 5, 7, 10].map((rate) {
              return OutlinedButton(
                onPressed: () {
                  setState(() {
                    commissionController.text = rate.toString();
                  });
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: primary,
                  side: BorderSide(
                    color: primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text("$rate%"),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget priceInput() {
    return TextField(
      controller: priceController,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          RegExp(r'^\d*\.?\d{0,2}'),
        ),
      ],
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        labelText: "Product Selling Price",
        prefixText: "NPR ",
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget calculationRow(
      String title,
      String amount, {
        bool highlighted = false,
        Color? amountColor,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: highlighted ? 14 : 13,
                fontWeight:
                highlighted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: highlighted ? 17 : 14,
              fontWeight: FontWeight.bold,
              color: amountColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget calculatorCard() {
    final validCommission =
        enteredCommission >= 0 && enteredCommission <= 100;

    final validPrice = productPrice > 0;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.calculate_outlined,
                color: Color(0xFF073D2E),
                size: 22,
              ),
              SizedBox(width: 9),
              Text(
                "Commission Calculator",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          priceInput(),
          const SizedBox(height: 18),
          if (validCommission && validPrice) ...[
            calculationRow(
              "Product Price",
              "NPR ${productPrice.toStringAsFixed(2)}",
            ),
            calculationRow(
              "Platform Commission (${enteredCommission.toStringAsFixed(2)}%)",
              "NPR ${commissionAmount.toStringAsFixed(2)}",
              amountColor: const Color(0xFFB7791F),
            ),
            const Divider(height: 15),
            calculationRow(
              "Seller Receives",
              "NPR ${sellerReceives.toStringAsFixed(2)}",
              highlighted: true,
              amountColor: primary,
            ),
          ] else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                "Enter a valid product price and commission rate "
                    "to see the calculation.",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget informationCard() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEE5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: primary,
            size: 22,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Commission Policy",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Commission is calculated only on successfully "
                      "completed transactions. Uploading a product or "
                      "receiving an order does not trigger commission.",
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void resetChanges() {
    setState(() {
      commissionController.text = currentCommission.toString();
    });
  }

  void saveChanges() {
    final newRate = enteredCommission;

    if (commissionController.text.trim().isEmpty ||
        newRate < 0 ||
        newRate > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter a commission rate between 0% and 100%."),
        ),
      );
      return;
    }

    if (!hasUnsavedChanges) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No changes to save."),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          title: const Text("Update Commission Rate?"),
          content: Text(
            "Are you sure you want to change the commission "
                "from ${currentCommission.toStringAsFixed(1)}% "
                "to ${newRate.toStringAsFixed(1)}%?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  previousCommission = currentCommission;
                  currentCommission = newRate;
                  commissionController.text =
                      currentCommission.toString();
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Commission settings updated successfully (demo).",
                    ),
                  ),
                );
              },
              child: const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final validCommission =
        enteredCommission >= 0 && enteredCommission <= 100;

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
                    currentRateCard(),
                    const SizedBox(height: 15),
                    previousRateCard(),
                    const SizedBox(height: 25),
                    sectionTitle(
                      "Commission Configuration",
                      "Manage the marketplace service fee.",
                    ),
                    const SizedBox(height: 15),
                    commissionEditor(),
                    const SizedBox(height: 25),
                    sectionTitle(
                      "Preview Calculation",
                      "See how commission affects seller earnings.",
                    ),
                    const SizedBox(height: 15),
                    calculatorCard(),
                    const SizedBox(height: 20),
                    informationCard(),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: resetChanges,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: primary,
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                              ),
                              side: BorderSide(color: primary),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text("Reset"),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton(
                            onPressed: validCommission
                                ? saveChanges
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text("Save Changes"),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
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
