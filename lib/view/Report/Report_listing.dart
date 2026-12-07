import 'package:flutter/material.dart';

class AppColors {
  static const green = Color(0xFF1F4D36);
  static const cream = Color(0xFFFAF8F1);
  static const sage = Color(0xFFDFE8DD);
  static const border = Color(0xFFE6E1D2);
  static const text = Color(0xFF1C221E);
  static const muted = Color(0xFF565E57);
  static const danger = Color(0xFF9B2C24);
  static const amberBg = Color(0xFFFBEEDD);
  static const amberText = Color(0xFF7A3E00);
}

enum ReportStatus { pending, kept, removed }

enum ReportFilter { pending, kept, removed, all }

class Report {
  Report({
    required this.id,
    required this.title,
    required this.seller,
    required this.price,
    required this.reportCount,
    required this.date,
    required this.reason,
    required this.note,
    this.status = ReportStatus.pending,
  });

  final String id;
  final String title;
  final String seller;
  final String price;
  final int reportCount;
  final String date;
  final String reason;
  final String note;
  ReportStatus status;
}

const removeReasons = [
  'Misleading description',
  'Counterfeit item',
  'Against store policy',
  'Wrong category',
];

class ReportedListingsPage extends StatefulWidget {
  const ReportedListingsPage({super.key});

  @override
  State<ReportedListingsPage> createState() => _ReportedListingsPageState();
}

class _ReportedListingsPageState extends State<ReportedListingsPage> {
  final List<Report> _reports = [
    Report(
      id: 'r1',
      title: 'Vintage 90s Detroit Canvas Jacket',
      seller: '@kathmandu_vintage',
      price: 'NPR 3,850',
      reportCount: 3,
      date: 'Today',
      reason: 'MISLEADING DESCRIPTION',
      note: 'Reported as not 100% cotton as stated.',
    ),
    Report(
      id: 'r2',
      title: 'Designer Leather Handbag',
      seller: '@thrift_corner',
      price: 'NPR 6,200',
      reportCount: 5,
      date: 'Yesterday',
      reason: 'POSSIBLE COUNTERFEIT',
      note: 'Buyers say the logo and stitching look fake.',
    ),
    Report(
      id: 'r3',
      title: 'Wool Knit Sweater',
      seller: '@pahadi_finds',
      price: 'NPR 1,400',
      reportCount: 1,
      date: '2 days ago',
      reason: 'WRONG CATEGORY',
      note: 'Listed under Shoes instead of Tops.',
    ),
    Report(
      id: 'r4',
      title: 'Denim Jacket, Size M',
      seller: '@retro_ktm',
      price: 'NPR 2,100',
      reportCount: 2,
      date: '3 days ago',
      reason: 'INAPPROPRIATE PHOTO',
      note: 'A photo shows personal information.',
    ),
  ];

  ReportFilter _filter = ReportFilter.pending;

  bool _matches(Report r, ReportFilter f) => switch (f) {
    ReportFilter.all => true,
    ReportFilter.pending => r.status == ReportStatus.pending,
    ReportFilter.kept => r.status == ReportStatus.kept,
    ReportFilter.removed => r.status == ReportStatus.removed,
  };

  int _count(ReportFilter f) => _reports.where((r) => _matches(r, f)).length;

  void _toast(String message, {SnackBarAction? action}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.text,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _keep(Report r) {
    setState(() => r.status = ReportStatus.kept);
    _toast(
      'Listing kept. Report dismissed.',
      action: SnackBarAction(
        label: 'UNDO',
        textColor: AppColors.sage,
        onPressed: () => setState(() => r.status = ReportStatus.pending),
      ),
    );
  }

  Future<void> _remove(Report r) async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => _RemoveSheet(title: r.title),
    );
    if (reason == null || !mounted) return;
    setState(() => r.status = ReportStatus.removed);
    _toast('Listing removed. Seller notified.');
  }

  void _undo(Report r) {
    setState(() => r.status = ReportStatus.pending);
    _toast('Moved back to Pending.');
  }

  @override
  Widget build(BuildContext context) {
    final items = _reports.where((r) => _matches(r, _filter)).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            const Divider(height: 1, color: AppColors.border),
            _TitleBar(onBack: () => Navigator.maybePop(context)),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Review each report, then keep the listing or remove it from the store.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _chip('Pending', ReportFilter.pending),
                        _chip('Kept', ReportFilter.kept),
                        _chip('Removed', ReportFilter.removed),
                        _chip('All', ReportFilter.all),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? const _EmptyState()
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _ReportCard(
                  report: items[i],
                  onKeep: () => _keep(items[i]),
                  onRemove: () => _remove(items[i]),
                  onUndo: () => _undo(items[i]),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 2,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.sage,
        onDestinationSelected: (i) {
          if (i != 2) {
            const names = ['Dashboard', 'Listings', 'Reports', 'Users'];
            _toast('${names[i]} screen is not built yet.');
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Listings',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Users',
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, ReportFilter f) {
    final selected = _filter == f;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text('$label (${_count(f)})'),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => setState(() => _filter = f),
        selectedColor: AppColors.green,
        backgroundColor: Colors.white,
        side: BorderSide(color: selected ? AppColors.green : AppColors.border),
        shape: const StadiumBorder(),
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: selected ? Colors.white : AppColors.text,
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 19,
            backgroundColor: AppColors.green,
            child: Text(
              'FT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Feri Thrift',
              style: TextStyle(
                color: AppColors.green,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.sage,
              borderRadius: BorderRadius.circular(99),
            ),
            child: const Text(
              'Admin',
              style: TextStyle(
                color: AppColors.green,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton.outlined(
            tooltip: 'Back',
            onPressed: onBack,
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border),
            ),
            icon: const Icon(Icons.arrow_back, size: 20),
          ),
          const Expanded(
            child: Text(
              'Reported Listings',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.sage,
            child: Icon(Icons.check, size: 30, color: AppColors.green),
          ),
          SizedBox(height: 10),
          Text(
            'Nothing to review',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            'No reports in this list.',
            style: TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    required this.report,
    required this.onKeep,
    required this.onRemove,
    required this.onUndo,
  });

  final Report report;
  final VoidCallback onKeep;
  final VoidCallback onRemove;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final pending = report.status == ReportStatus.pending;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: const Color(0xFFECE9DC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.image_outlined, color: AppColors.muted),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            report.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _StatusBadge(report.status),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${report.seller} • ${report.price}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${report.reportCount} '
                          '${report.reportCount == 1 ? 'report' : 'reports'}'
                          ' • ${report.date}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.amberBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report.reason,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: AppColors.amberText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  report.note,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Color(0xFF4A3A2A),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (pending)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onKeep,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      foregroundColor: AppColors.green,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Keep Listing'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: onRemove,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      backgroundColor: AppColors.danger,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Remove'),
                  ),
                ),
              ],
            )
          else
            OutlinedButton(
              onPressed: onUndo,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: AppColors.green,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Undo and Review Again'),
            ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge(this.status);

  final ReportStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (status) {
      ReportStatus.pending => ('Pending', AppColors.amberBg, AppColors.amberText),
      ReportStatus.kept => ('Kept', AppColors.sage, AppColors.green),
      ReportStatus.removed => (
      'Removed',
      const Color(0xFFF6E0DD),
      const Color(0xFF8A2A22),
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}

class _RemoveSheet extends StatefulWidget {
  const _RemoveSheet({required this.title});

  final String title;

  @override
  State<_RemoveSheet> createState() => _RemoveSheetState();
}

class _RemoveSheetState extends State<_RemoveSheet> {
  String _reason = removeReasons.first;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Remove this listing?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: widget.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  const TextSpan(
                    text: ' will be taken off the store and the seller will '
                        'be told why. You can undo this from the Removed tab.',
                  ),
                ],
              ),
              style: const TextStyle(
                fontSize: 13,
                height: 1.6,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Reason sent to the seller',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final r in removeReasons)
                  ChoiceChip(
                    label: Text(r),
                    selected: _reason == r,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _reason = r),
                    selectedColor: AppColors.sage,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: _reason == r ? AppColors.green : AppColors.border,
                    ),
                    shape: const StadiumBorder(),
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _reason == r ? AppColors.green : AppColors.text,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pop(context, _reason),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: AppColors.danger,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Remove Listing'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                foregroundColor: AppColors.green,
                backgroundColor: Colors.white,
                side: const BorderSide(color: AppColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}