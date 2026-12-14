import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';

class SellerAnalyticsScreen extends StatelessWidget {
  const SellerAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Seller Insights & Analytics',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time range selector
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.chip.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Time period: Last 30 Days', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Icon(Icons.calendar_today, size: 16, color: AppColors.primary),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Key Performance Indicators Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.6,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: const [
                _KpiCard(
                  title: 'Total Listing Views',
                  value: '2,480',
                  change: '+18.2%',
                  icon: Icons.remove_red_eye,
                ),
                _KpiCard(
                  title: 'Conversion Rate',
                  value: '4.2%',
                  change: '+0.5%',
                  icon: Icons.shopping_bag,
                ),
                _KpiCard(
                  title: 'Avg Order Value',
                  value: '\$78.50',
                  change: '+\$4.20',
                  icon: Icons.attach_money,
                ),
                _KpiCard(
                  title: 'Repeat Buyers',
                  value: '24%',
                  change: '+3.1%',
                  icon: Icons.people_alt,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Category breakdown bar visual
            const Text(
              'SALES BY CATEGORY',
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
                  _CategoryProgressRow(category: 'Outerwear & Jackets', percentage: 0.45, label: '45% (\$665.00)'),
                  SizedBox(height: 10),
                  _CategoryProgressRow(category: 'Sweaters & Knits', percentage: 0.30, label: '30% (\$444.00)'),
                  SizedBox(height: 10),
                  _CategoryProgressRow(category: 'Footwear & Boots', percentage: 0.15, label: '15% (\$222.00)'),
                  SizedBox(height: 10),
                  _CategoryProgressRow(category: 'Vintage Accessories', percentage: 0.10, label: '10% (\$151.50)'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Top performing items
            const Text(
              'TOP PERFORMING LISTINGS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 12),

            _buildTopItemTile(
              rank: '#1',
              title: '90s Vintage Leather Biker Jacket',
              views: '420 views',
              likes: '68 likes',
              earnings: '\$145.00',
            ),
            _buildTopItemTile(
              rank: '#2',
              title: 'Retro Oversized Knit Sweater',
              views: '290 views',
              likes: '45 likes',
              earnings: '\$58.00',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopItemTile({
    required String rank,
    required String title,
    required String views,
    required String likes,
    required String earnings,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.chip.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              rank,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text('$views • $likes', style: const TextStyle(fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ),
          Text(
            earnings,
            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final IconData icon;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.chip.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              Text(
                change,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: AppColors.muted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CategoryProgressRow extends StatelessWidget {
  final String category;
  final double percentage;
  final String label;

  const _CategoryProgressRow({
    required this.category,
    required this.percentage,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(category, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percentage,
            minHeight: 8,
            backgroundColor: AppColors.chip.withOpacity(0.4),
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
