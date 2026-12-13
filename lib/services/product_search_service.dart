/// Pure Dart singleton service for keyword search over the Feri Thrift catalogue.
///
/// Works against the product data shape used by the home feed / search page
/// (`List<Map<String, dynamic>>` with at least 'name' and 'brand' keys).
/// No Flutter imports, no external packages.
class ProductSearchService {
  ProductSearchService._();
  static final ProductSearchService instance = ProductSearchService._();

  /// The existing demo / home-feed catalogue.
  /// NOTE: the search page ALSO holds its own copy today; the page will
  /// reference this list so keyword search and the grid stay on one source.
  final List<Map<String, dynamic>> allProducts = [
    {'brand': 'Carhartt', 'name': '90s Detroit Canvas', 'price': 3850.0, 'old': '6,500', 'tag': 'Like New', 'loc': 'KTM', 'img': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=400', 'color': 0xFFE8DECC, 'size': 'L', 'category': 'Outerwear'},
    {'brand': 'Nike', 'name': 'Acid Wash Nirvana', 'price': 1200.0, 'old': '2,100', 'tag': 'Good Cond.', 'loc': 'Lalitpur', 'img': 'https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400', 'color': 0xFFDCDCDC, 'size': 'M', 'category': 'Tops & Knits'},
    {'brand': 'Champion', 'name': 'Heavy Oatmeal...', 'price': 2400.0, 'old': '4,200', 'tag': 'Pristine', 'loc': 'Patan', 'img': 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400', 'color': 0xFFF3EBE1, 'size': 'L', 'category': 'Tops & Knits'},
    {'brand': 'Nike', 'name': 'Dunk Low Vintage', 'price': 7500.0, 'old': '14,000', 'tag': 'Gently Worn', 'loc': 'Pokhara', 'img': 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=400', 'color': 0xFFE2E8DD, 'size': 'S', 'category': 'Outerwear'},
    {'brand': 'Levi\'s', 'name': 'Straight Raw...', 'price': 2900.0, 'old': '5,800', 'tag': 'Excellent', 'loc': 'KTM', 'img': 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400', 'color': 0xFF4B5A75, 'size': 'M', 'category': 'Denim & Pants'},
    {'brand': 'Carhartt', 'name': 'Olive Utility...', 'price': 1850.0, 'old': '3,200', 'tag': 'Like New', 'loc': 'Lalitpur', 'img': 'https://images.unsplash.com/photo-1596755094514-f87e32f85e2c?w=400', 'color': 0xFF595E4C, 'size': 'L', 'category': 'Outerwear'},
  ];

  /// Filters `source` by keyword.
  /// - Trims the query; if empty returns `source` unchanged.
  /// - Lowercases and splits the query into words.
  /// - A product matches only if EVERY word appears in its
  ///   name, brand, or description (case-insensitive).
  List<Map<String, dynamic>> searchByKeyword(
      List<Map<String, dynamic>> source,
      String query,
      ) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return source;

    final words = trimmed
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return source;

    return source.where((product) {
      final haystack = <String>[
        (product['name'] ?? '').toString(),
        (product['brand'] ?? '').toString(),
        (product['description'] ?? '').toString(),
      ].join(' ').toLowerCase();

      return words.every(haystack.contains);
    }).toList();
  }

  /// Distinct titles and brands containing the query.
  /// Returns [] when the trimmed query has fewer than 2 characters.
  /// Items that START with the query come first, then the rest, capped at [max].
  List<String> suggestions(String query, {int max = 6}) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.length < 2) return const [];

    final seen = <String>{};
    final startsWith = <String>[];
    final contains = <String>[];

    for (final p in allProducts) {
      for (final field in [p['name'], p['brand']]) {
        final value = (field ?? '').toString();
        if (value.isEmpty) continue;
        final lower = value.toLowerCase();
        if (!lower.contains(trimmed)) continue;
        if (!seen.add(value)) continue;
        if (lower.startsWith(trimmed)) {
          startsWith.add(value);
        } else {
          contains.add(value);
        }
      }
    }

    final combined = [...startsWith, ...contains];
    return combined.length > max ? combined.sublist(0, max) : combined;
  }

  /// Suggested keyword chips used by the empty state.
  final List<String> popularKeywords = const [
    'jacket',
    'sweater',
    'jeans',
    'dress',
    'sneakers',
    'hoodie',
  ];
}