
import 'package:flutter/material.dart';

class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  State<AdminReportsScreen> createState() =>
      _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  static const primary = Color(0xFF073D2E);
  static const background = Color(0xFFFAFAF3);
  static const cardColor = Color(0xFFF2F3EA);

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> reports = [
    {
      'id': 'RPT-001',
      'type': 'Seller',
      'target': 'ram_thrift',
      'reason': 'Scam or fraudulent behavior',
      'description':
      'The seller requested payment outside the platform '
          'and did not respond after receiving the money.',
      'reportedBy': 'Pemba Sherpa',
      'date': 'Dec 10, 2026',
      'status': 'Pending',
    },
    {
      'id': 'RPT-002',
      'type': 'Listing',
      'target': 'Vintage Denim Jacket',
      'reason': 'Fake or misleading listing',
      'description':
      'The uploaded pictures appear different from '
          'the actual product description.',
      'reportedBy': 'Salina Tamang',
      'date': 'Dec 09, 2026',
      'status': 'Pending',
    },
    {
      'id': 'RPT-003',
      'type': 'Seller',
      'target': 'fashion_hub',
      'reason': 'Harassment or inappropriate behavior',
      'description':
      'The seller sent inappropriate messages '
          'during a conversation.',
      'reportedBy': 'Biraj Gurung',
      'date': 'Dec 08, 2026',
      'status': 'Resolved',
    },
    {
      'id': 'RPT-004',
      'type': 'Listing',
      'target': 'Nike Air Jordan Shoes',
      'reason': 'Counterfeit product',
      'description':
      'The listing claims the shoes are original '
          'but the product information seems suspicious.',
      'reportedBy': 'Chinu Rai',
      'date': 'Dec 07, 2026',
      'status': 'Dismissed',
    },
  ];

  List<Map<String, dynamic>> get filteredReports {
    if (selectedFilter == 'All') {
      return reports;
    }

    return reports.where((report) {
      return report['status'] == selectedFilter;
    }).toList();
  }

  int get pendingCount =>
      reports.where((r) => r['status'] == 'Pending').length;

  int get resolvedCount =>
      reports.where((r) => r['status'] == 'Resolved').length;

  int get dismissedCount =>
      reports.where((r) => r['status'] == 'Dismissed').length;

  Color statusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange.shade700;
      case 'Resolved':
        return Colors.green.shade700;
      case 'Dismissed':
        return Colors.red.shade700;
      default:
        return primary;
    }
  }

  void updateStatus(
      Map<String, dynamic> report,
      String status,
      ) {
    setState(() {
      report['status'] = status;
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Report marked as $status'),
        backgroundColor: primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void showReportDetails(Map<String, dynamic> report) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final status = report['status'];

            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Center(
                      child: Container(
                        height: 4,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Report Details',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: primary,
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              Navigator.pop(sheetContext),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    _detailRow('Report ID', report['id']),
                    _detailRow('Report Type', report['type']),
                    _detailRow('Reported Target', report['target']),
                    _detailRow('Reported By', report['reportedBy']),
                    _detailRow('Date Submitted', report['date']),
                    _detailRow('Reason', report['reason']),

                    const SizedBox(height: 16),

                    const Text(
                      'Description',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        report['description'],
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Text(
                          'Current Status: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _statusBadge(status),
                      ],
                    ),

                    const SizedBox(height: 20),

                    if (status == 'Pending') ...[
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            updateStatus(report, 'Resolved');
                          },
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Mark as Resolved'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            updateStatus(report, 'Dismissed');
                          },
                          icon: const Icon(Icons.close),
                          label: const Text('Dismiss Report'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red.shade700,
                            side: BorderSide(
                              color: Colors.red.shade300,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () =>
                              Navigator.pop(sheetContext),
                          child: const Text('Close'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    final color = statusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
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

  Widget _statCard(
      String title,
      int count,
      Color color,
      IconData icon,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),

            const SizedBox(height: 10),

            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportCard(Map<String, dynamic> report) {
    final type = report['type'];

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                report['id'],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
              _statusBadge(report['status']),
            ],
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  type == 'Seller'
                      ? Icons.person_outline
                      : Icons.inventory_2_outlined,
                  color: primary,
                  size: 23,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      report['target'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Reported $type',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            report['reason'],
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            'Reported by ${report['reportedBy']}',
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            report['date'],
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black45,
            ),
          ),

          const SizedBox(height: 13),

          SizedBox(
            width: double.infinity,
            height: 42,
            child: OutlinedButton(
              onPressed: () => showReportDetails(report),
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                side: const BorderSide(color: primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: primary,
        elevation: 0,
        title: const Text(
          'Report Management',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text(
            'User Reports',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: primary,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Review and manage reports submitted by '
                'Feri marketplace users.',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 13,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 22),

          // Statistics

          Row(
            children: [
              _statCard(
                'Total',
                reports.length,
                primary,
                Icons.flag_outlined,
              ),

              const SizedBox(width: 10),

              _statCard(
                'Pending',
                pendingCount,
                Colors.orange.shade700,
                Icons.pending_actions,
              ),

              const SizedBox(width: 10),

              _statCard(
                'Resolved',
                resolvedCount,
                Colors.green.shade700,
                Icons.check_circle_outline,
              ),
            ],
          ),

          const SizedBox(height: 22),

          // Filter

          const Text(
            'Filter Reports',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Pending', 'Resolved', 'Dismissed']
                  .map((filter) {
                final isSelected = selectedFilter == filter;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    selectedColor: primary,
                    backgroundColor: cardColor,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    side: BorderSide.none,
                    showCheckmark: false,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Reports',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                '${filteredReports.length} reports',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          if (filteredReports.isEmpty)
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.inbox_outlined,
                    size: 42,
                    color: primary,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No reports found',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'There are no reports in this category.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            )
          else
            ...filteredReports.map(_reportCard),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
