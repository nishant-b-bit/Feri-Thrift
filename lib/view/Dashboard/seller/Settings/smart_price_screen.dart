import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class SmartPriceScreen extends StatefulWidget {
  const SmartPriceScreen({super.key});

  @override
  State<SmartPriceScreen> createState() => _SmartPriceScreenState();
}

class _SmartPriceScreenState extends State<SmartPriceScreen> {
  bool _enableGlobalSmartPrice = true;
  double _maxMarkdownPercentage = 20.0;
  bool _autoAcceptHighOffers = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Smart Pricing AI Engine',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI Info Header Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: const [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI Demand Engine',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Smart Price analyzes 10,000+ thrift market trends to adjust prices and sell items 3x faster.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'AUTOMATED PRICING RULES',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Enable Smart Price AI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: const Text('Allow AI to drop price gradually if no views after 14 days.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                    value: _enableGlobalSmartPrice,
                    onChanged: (val) => setState(() => _enableGlobalSmartPrice = val),
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text(
                    'Maximum Automatic Markdown Floor: ${_maxMarkdownPercentage.round()}%',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Your price will never drop below this percentage of the original listing price.',
                    style: TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
                  Slider(
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.chip,
                    min: 5.0,
                    max: 40.0,
                    divisions: 7,
                    value: _maxMarkdownPercentage,
                    onChanged: (val) => setState(() => _maxMarkdownPercentage = val),
                  ),
                  const Divider(),
                  SwitchListTile(
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Auto-Accept Offers Above 90%', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: const Text('Automatically accept buyer offers that are within 10% of asking price.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
                    value: _autoAcceptHighOffers,
                    onChanged: (val) => setState(() => _autoAcceptHighOffers = val),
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
                    const SnackBar(content: Text('Smart Price AI settings saved.')),
                  );
                  Navigator.pop(context);
                },
                child: const Text('Save AI Rules', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
