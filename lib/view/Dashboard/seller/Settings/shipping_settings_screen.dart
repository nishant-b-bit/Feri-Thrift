import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class ShippingSettingsScreen extends StatefulWidget {
  const ShippingSettingsScreen({super.key});

  @override
  State<ShippingSettingsScreen> createState() => _ShippingSettingsScreenState();
}

class _ShippingSettingsScreenState extends State<ShippingSettingsScreen> {
  bool _offerFreeShipping = false;
  bool _autoGenerateLabels = true;
  String _defaultCarrier = 'USPS Priority Mail';
  String _dispatchTime = '1-2 Business Days';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Shipping Settings & Rules',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'RETURN & SHIP FROM ADDRESS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Vintage Thrift Studio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('123 Eco Way, Suite 4B\nPortland, OR 97201', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Edit', style: TextStyle(color: AppColors.primary)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'CARRIER & FULFILLMENT PREFERENCES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Auto-Generate Prepaid Labels', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: const Text('Create printable USPS labels as soon as buyer pays.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                    value: _autoGenerateLabels,
                    onChanged: (val) => setState(() => _autoGenerateLabels = val),
                  ),
                  const Divider(),
                  SwitchListTile(
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Offer Free Shipping on All Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: const Text('Seller pays shipping costs (Increases sale conversion).', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                    value: _offerFreeShipping,
                    onChanged: (val) => setState(() => _offerFreeShipping = val),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Shipping settings saved.')),
                  );
                  Navigator.pop(context);
                },
                child: const Text('Save Shipping Preferences', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
