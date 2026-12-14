import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class ShippingDetailsScreen extends StatelessWidget {
  final String orderId;

  const ShippingDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          'Shipping Label & Details ($orderId)',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shipping Label Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'USPS PRIORITY MAIL',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: Colors.black,
                        child: const Text(
                          'P',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  const Text('SHIP FROM:', style: TextStyle(fontSize: 10, color: Colors.grey)),
                  const Text('Vintage Thrift Studio\n123 Eco Way, Portland, OR 97201', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 12),
                  const Text('SHIP TO:', style: TextStyle(fontSize: 10, color: Colors.grey)),
                  const Text('Alex Mercer\n742 Evergreen Terrace\nSpringfield, OR 97477', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Center(
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          width: double.infinity,
                          color: Colors.black12,
                          child: const Center(
                            child: Text(
                              '||||||||||||||||||||||||||||||||||||||||||||||||||||||||',
                              style: TextStyle(fontFamily: 'monospace', letterSpacing: 2, fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('TRACKING #: 9400 1000 0000 0000 0000 00', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),


            const Text(
              'PACKAGE WEIGHT & DIMENSIONS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Column(
                children: const [
                  ListTile(
                    dense: true,
                    title: Text('Preset Box'),
                    trailing: Text('USPS Medium Flat Rate (\$14.50)'),
                  ),
                  Divider(),
                  ListTile(
                    dense: true,
                    title: Text('Estimated Weight'),
                    trailing: Text('1 lb 8 oz'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Label sent to printer!')),
                      );
                    },
                    icon: const Icon(Icons.print),
                    label: const Text('Print Label'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Label downloaded as PDF')),
                      );
                    },
                    icon: const Icon(Icons.download, color: Colors.white),
                    label: const Text('Download PDF', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
