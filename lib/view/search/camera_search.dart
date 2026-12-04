import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const FeriThriftApp());

class AppColors {
  static const green = Color(0xFF1F4D36);
  static const cream = Color(0xFFFAF8F1);
  static const sand = Color(0xFFF0EFE4);
  static const sage = Color(0xFFDFE8DD);
  static const border = Color(0xFFE6E1D2);
  static const text = Color(0xFF1C221E);
  static const muted = Color(0xFF565E57);
}

class FeriThriftApp extends StatelessWidget {
  const FeriThriftApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.green,
        primary: AppColors.green,
        surface: AppColors.cream,
      ),
      scaffoldBackgroundColor: AppColors.cream,
    );

    return MaterialApp(
      title: 'Feri Thrift',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
          bodyColor: AppColors.text,
          displayColor: AppColors.text,
        ),
      ),
      home: const SearchByPhotoPage(),
    );
  }
}

enum SearchStep { empty, preview, results }

class Product {
  const Product(this.name, this.price, this.match);

  final String name;
  final String price;
  final String match;
}

// Sample data. Replace with the response from your image search API.
const sampleResults = [
  Product('Vintage 90s Detroit Canvas Jacket', 'NPR 3,850', '[Match %]'),
  Product('[Item name]', 'NPR [price]', '[Match %]'),
  Product('[Item name]', 'NPR [price]', '[Match %]'),
  Product('[Item name]', 'NPR [price]', '[Match %]'),
];

class SearchByPhotoPage extends StatefulWidget {
  const SearchByPhotoPage({super.key});

  @override
  State<SearchByPhotoPage> createState() => _SearchByPhotoPageState();
}

class _SearchByPhotoPageState extends State<SearchByPhotoPage> {
  final _picker = ImagePicker();
  SearchStep _step = SearchStep.empty;
  Uint8List? _photo;

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null) return; // user cancelled
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _photo = bytes;
        _step = SearchStep.preview;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the photo. Check app permissions.'),
        ),
      );
    }
  }

  void _search() {
    // TODO: upload _photo to your backend and show the returned items.
    setState(() => _step = SearchStep.results);
  }

  void _reset() {
    setState(() {
      _photo = null;
      _step = SearchStep.empty;
    });
  }

  void _back() {
    if (_step == SearchStep.empty) {
      Navigator.maybePop(context);
    } else {
      _reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _BrandHeader(),
            const Divider(height: 1, color: AppColors.border),
            _TitleBar(onBack: _back),
            Expanded(
              child: ListView(
                key: ValueKey(_step),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                children: switch (_step) {
                  SearchStep.empty => _emptyView(),
                  SearchStep.preview => _previewView(),
                  SearchStep.results => _resultsView(),
                },
              ),
            ),
          ],
        ),
      ),
      // The action buttons stay pinned directly above the navigation bar.
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _actionBar(),
          const _BottomBar(),
        ],
      ),
    );
  }

  Widget _actionBar() {
    final buttons = switch (_step) {
      SearchStep.empty => <Widget>[
        _PrimaryButton(
          label: 'Take Photo',
          icon: Icons.photo_camera_outlined,
          onPressed: () => _pick(ImageSource.camera),
        ),
        const SizedBox(height: 10),
        _SecondaryButton(
          label: 'Upload from Gallery',
          icon: Icons.photo_library_outlined,
          onPressed: () => _pick(ImageSource.gallery),
        ),
      ],
      SearchStep.preview => <Widget>[
        _PrimaryButton(
          label: 'Search Similar Pieces',
          icon: Icons.search,
          onPressed: _search,
        ),
        const SizedBox(height: 10),
        _SecondaryButton(
          label: 'Choose Another Photo',
          icon: Icons.refresh,
          onPressed: _reset,
        ),
      ],
      SearchStep.results => <Widget>[
        _PrimaryButton(
          label: 'New Search',
          icon: Icons.photo_camera_outlined,
          onPressed: _reset,
        ),
      ],
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: buttons),
    );
  }

  List<Widget> _emptyView() {
    return [
      const Text(
        'VISUAL SEARCH',
        style: TextStyle(
          color: AppColors.green,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
        ),
      ),
      const SizedBox(height: 6),
      const Text(
        'Find a thrift piece from a picture',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 6),
      const Text(
        'Snap or upload a photo and we’ll look for similar pieces.',
        style: TextStyle(fontSize: 13, height: 1.6, color: AppColors.muted),
      ),
      const SizedBox(height: 14),
      const _DropZone(),
      const SizedBox(height: 14),
      const _TipsCard(),
    ];
  }

  List<Widget> _previewView() {
    return [
      ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.memory(
          _photo!,
          height: 400,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    ];
  }

  List<Widget> _resultsView() {
    return [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: _cardDecoration(),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(
                _photo!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Your photo',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      const Text(
        'Similar pieces (sample results)',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 14),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: sampleResults.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: 240,
        ),
        itemBuilder: (_, i) => _ProductCard(sampleResults[i]),
      ),
    ];
  }
}

BoxDecoration _cardDecoration({Color color = Colors.white}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border),
  );
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
      child: Row(
        children: [
          // Swap for Image.asset('assets/logo.png') when you add your logo.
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
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            color: AppColors.green,
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            tooltip: 'Bag',
            onPressed: () {},
            color: AppColors.green,
            icon: const Icon(Icons.shopping_bag_outlined),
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
              'Search by Photo',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 48), // keeps the title centred
        ],
      ),
    );
  }
}

class _DropZone extends StatelessWidget {
  const _DropZone();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedBorderPainter(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: AppColors.sand,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.sage,
              child: Icon(
                Icons.photo_camera_outlined,
                size: 34,
                color: AppColors.green,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Add a photo of the item',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 6),
            Text(
              'JPG or PNG, one item per photo',
              style: TextStyle(fontSize: 12, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF9FB3A4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18)),
      );
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 10) {
        canvas.drawPath(metric.extractPath(d, d + 6), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _TipsCard extends StatelessWidget {
  const _TipsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: _cardDecoration(color: const Color(0xFFF6F3E6)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tips for better matches',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.green,
            ),
          ),
          SizedBox(height: 6),
          _Tip('Light', 'use daylight and a plain background.'),
          _Tip('Framing', 'keep the whole piece in view.'),
          _Tip('Details', 'a clear tag or label helps.'),
        ],
      ),
    );
  }
}

class _Tip extends StatelessWidget {
  const _Tip(this.title, this.body);

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            TextSpan(text: body),
          ],
        ),
        style: const TextStyle(fontSize: 12, color: AppColors.muted),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard(this.product);

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Expanded(
            child: ColoredBox(
              color: AppColors.sand,
              child: Icon(Icons.image_outlined, color: AppColors.muted),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.sage,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    product.match,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.green,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  product.price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 2,
      backgroundColor: Colors.white,
      indicatorColor: AppColors.sage,
      onDestinationSelected: (index) {
        // TODO: navigate to the other tabs.
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          label: 'Categories',
        ),
        NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}
