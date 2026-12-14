import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  final List<Map<String, dynamic>> _transactions = const [
    {
      'title': 'Payout to Bank (**** 4829)',
      'date': 'Oct 24, 2024',
      'amount': -450.00,
      'status': 'Completed',
    },
    {
      'title': 'Escrow Release: Order #FT-9780',
      'date': 'Oct 22, 2024',
      'amount': 110.00,
      'status': 'Released',
    },
    {
      'title': 'Escrow Release: Order #FT-9742',
      'date': 'Oct 18, 2024',
      'amount': 85.00,
      'status': 'Released',
    },
    {
      'title': 'Escrow Hold: Order #FT-9821',
      'date': 'Today',
      'amount': 145.00,
      'status': 'Pending Escrow',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Seller Earnings & Payouts',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Available Balance Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Available for Withdrawal',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '\$682.50',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Payout requested to Chase Bank (*4829)')),
                            );
                          },
                          icon: const Icon(Icons.account_balance, color: Colors.white, size: 18),
                          label: const Text(
                            'Transfer to Bank',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Escrow breakdown summary cards
            Row(
              children: [
                Expanded(
                  child: _buildBalanceSummaryCard(
                    title: 'Pending Escrow',
                    amount: '\$203.00',
                    subtitle: 'Held until buyer receives',
                    icon: Icons.shield,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildBalanceSummaryCard(
                    title: 'Lifetime Sales',
                    amount: '\$4,890.00',
                    subtitle: '62 items sold',
                    icon: Icons.trending_up,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Payout account info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.account_balance, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Chase Bank • Checking (*4829)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('Default Payout Method • Instant Transfer Eligible', style: TextStyle(fontSize: 11, color: AppColors.muted)),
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
              'TRANSACTION HISTORY',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 12),

            // Transactions List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _transactions.length,
              itemBuilder: (context, index) {
                final item = _transactions[index];
                final isNegative = item['amount'] < 0;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.chip.withOpacity(0.4)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.chip.withOpacity(0.4),
                        child: Icon(
                          isNegative ? Icons.north_east : Icons.south_west,
                          color: isNegative ? AppColors.accent : AppColors.primary,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title'],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${item['date']} • ${item['status']}',
                              style: const TextStyle(fontSize: 11, color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${isNegative ? '-' : '+'}\$${item['amount'].abs().toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isNegative ? Colors.black87 : AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceSummaryCard({
    required String title,
    required String amount,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.chip.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              Icon(icon, size: 18, color: color),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            amount,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
        ],
      ),
    );
  }
}
