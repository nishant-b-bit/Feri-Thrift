import 'dart:async';

import 'package:flutter/material.dart';
import '../../services/product_search_service.dart';
import 'saved_searches_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final Color green = const Color(0xFF15583F);
  final Color background = const Color(0xFFFAFAF3);
  final Color textDark = const Color(0xFF171717);
  final Color grey = const Color(0xFF60717A);

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  // Keyword search state
  String _submittedQuery = '';
  List<String> _suggestions = const [];
  Timer? _debounce;
  bool _showSuggestions = false;

  // Applied Filters
  List<String> appliedFilters = [];

  // Filter States (UNCHANGED — owned here as before)
  Set<String> activeSizes = {};
  Set<String> activeBrands = {};
  double? activeMinPrice;
  double? activeMaxPrice;

  // Category State
  String selectedCategory = 'All';

  // RECENT SEARCHES (Starts empty)
  List<String> recentSearches = [];

  // SAVED SEARCHES (UI prototype data)
  final List<Map<String, dynamic>> savedSearches = [];

  // Product Data — delegates to the shared service catalogue so keyword
  // search and the grid operate on exactly the same list.
  List<Map<String, dynamic>> get products =>
      ProductSearchService.instance.allProducts;

  // --- FILTER LOGIC (UNCHANGED, reused as the single filter function) ---
  // Returns ALL products with the current filters applied (no keyword).
  List<Map<String, dynamic>> get filteredProducts {
    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' || product['category'] == selectedCategory;
      final matchesSize =
          activeSizes.isEmpty || activeSizes.contains(product['size']);
      final matchesBrand =
          activeBrands.isEmpty || activeBrands.contains(product['brand']);

      final price = product['price'] as double;
      final matchesMin = activeMinPrice == null || price >= activeMinPrice!;
      final matchesMax = activeMaxPrice == null || price <= activeMaxPrice!;

      return matchesCategory &&
          matchesSize &&
          matchesBrand &&
          matchesMin &&
          matchesMax;
    }).toList();
  }

  // SINGLE source of truth for the visible grid.
  // 1) Keyword narrows first.  2) Existing filter function narrows further.
  List<Map<String, dynamic>> get _visibleProducts {
    final keywordFiltered = ProductSearchService.instance
        .searchByKeyword(products, _submittedQuery);
    // Reuse the EXACT existing filter predicate by swapping the products
    // source. Because filteredProducts reads `products`, we replicate its
    // body here against the keyword-filtered list so keyword + filters
    // apply together without rewriting the filter rules.
    return keywordFiltered.where((product) {
      final matchesCategory =
          selectedCategory == 'All' || product['category'] == selectedCategory;
      final matchesSize =
          activeSizes.isEmpty || activeSizes.contains(product['size']);
      final matchesBrand =
          activeBrands.isEmpty || activeBrands.contains(product['brand']);

      final price = product['price'] as double;
      final matchesMin = activeMinPrice == null || price >= activeMinPrice!;
      final matchesMax = activeMaxPrice == null || price <= activeMaxPrice!;

      return matchesCategory &&
          matchesSize &&
          matchesBrand &&
          matchesMin &&
          matchesMax;
    }).toList();
  }

  bool get _hasActiveFilters =>
      selectedCategory != 'All' ||
          activeSizes.isNotEmpty ||
          activeBrands.isNotEmpty ||
          activeMinPrice != null ||
          activeMaxPrice != null;

  // Function to save search to history
  void _saveSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      recentSearches
          .removeWhere((item) => item.toLowerCase() == query.trim().toLowerCase());
      recentSearches.insert(0, query.trim());
      if (recentSearches.length > 6) {
        recentSearches.removeLast();
      }
    });
  }

  // Save the current keyword, category and filters.
  void _saveCurrentSearch() {
    final hasSearch = _submittedQuery.trim().isNotEmpty ||
        selectedCategory != 'All' ||
        appliedFilters.isNotEmpty;

    if (!hasSearch) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Search for an item or apply filters first.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (savedSearches.length >= 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can save up to 10 searches.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final title = _submittedQuery.trim().isNotEmpty
        ? _submittedQuery.trim()
        : selectedCategory == 'All'
        ? 'Filtered Products'
        : selectedCategory;

    final filterParts = <String>[];
    if (selectedCategory != 'All') {
      filterParts.add('Category: $selectedCategory');
    }
    filterParts.addAll(appliedFilters);

    final filterText =
    filterParts.isEmpty ? 'No additional filters' : filterParts.join(' • ');

    final alreadySaved = savedSearches.any((item) =>
    item['title'] == title && item['filters'] == filterText);

    if (alreadySaved) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This search is already saved.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      savedSearches.add({
        'title': title,
        'category': selectedCategory,
        'filters': filterText,
        'price': activeMinPrice != null || activeMaxPrice != null
            ? 'NPR ${activeMinPrice ?? 0} - ${activeMaxPrice ?? 'Any'}'
            : 'Any Price',
        'date': 'Saved just now',
        'alerts': true,
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Search saved successfully!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openSavedSearches() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SavedSearchesPage(
          savedSearches: savedSearches,
        ),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  // --- Keyword search handlers ---

  void _onQueryChanged(String value) {
    setState(() {
      // Clear icon visibility driven by controller.text via the TextField
      // itself; we still need to refresh so it reflects immediately.
    });

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      final trimmed = value.trim();
      if (trimmed.length < 2) {
        if (!mounted) return;
        setState(() => _suggestions = const []);
        return;
      }
      final results = ProductSearchService.instance.suggestions(trimmed);
      if (!mounted) return;
      setState(() {
        _suggestions = results;
        _showSuggestions = _searchFocus.hasFocus;
      });
    });
  }

  void _submitSearch(String value) {
    final trimmed = value.trim();
    _debounce?.cancel();
    _searchFocus.unfocus();
    setState(() {
      _submittedQuery = trimmed;
      _showSuggestions = false;
      _suggestions = const [];
    });
    if (trimmed.isNotEmpty) _saveSearch(trimmed);
  }

  void _applySuggestion(String suggestion) {
    _searchController.text = suggestion;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: suggestion.length),
    );
    _submitSearch(suggestion);
  }

  void _clearKeyword() {
    _searchController.clear();
    _debounce?.cancel();
    setState(() {
      _submittedQuery = '';
      _suggestions = const [];
      _showSuggestions = false;
    });
    _searchFocus.requestFocus();
  }

  void _clearFiltersOnly() {
    setState(() {
      activeSizes = {};
      activeBrands = {};
      activeMinPrice = null;
      activeMaxPrice = null;
      appliedFilters.clear();
    });
  }

  @override
  void initState() {
    super.initState();
    _searchFocus.addListener(() {
      if (!mounted) return;
      if (!_searchFocus.hasFocus && _showSuggestions) {
        setState(() => _showSuggestions = false);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleProducts;
    final hasKeyword = _submittedQuery.isNotEmpty;
    final filterCount = appliedFilters.length +
        (selectedCategory != 'All' ? 1 : 0);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        toolbarHeight: 70,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.eco, color: green)),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Feri Thrift',
                style: TextStyle(
                    color: green,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text('KATHMANDU •\nCONSCIOUS',
                style: TextStyle(
                    color: grey,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5)),
          ],
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black),
              onPressed: () {}),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
                radius: 16,
                backgroundColor: green.withOpacity(0.1),
                child: Icon(Icons.person, color: green, size: 20)),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // SEARCH BAR
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5)
                            ]),
                        child: const Icon(Icons.arrow_back, size: 20),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 5)
                            ]),
                        child: TextField(
                          controller: _searchController,
                          focusNode: _searchFocus,
                          textInputAction: TextInputAction.search,
                          onChanged: _onQueryChanged,
                          onSubmitted: _submitSearch,
                          onTap: () {
                            if (_searchController.text.trim().length >= 2 &&
                                _suggestions.isNotEmpty) {
                              setState(() => _showSuggestions = true);
                            }
                          },
                          decoration: InputDecoration(
                            hintText: 'Search jackets, brands, styles',
                            hintStyle: TextStyle(color: grey, fontSize: 14),
                            prefixIcon:
                            const Icon(Icons.search, color: Colors.black),
                            suffixIcon: _searchController.text.isEmpty
                                ? null
                                : IconButton(
                              icon: const Icon(Icons.close,
                                  color: Colors.grey, size: 18),
                              onPressed: _clearKeyword,
                            ),
                            border: InputBorder.none,
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 13),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // EXISTING FILTER BUTTON — unchanged position & style.
                    GestureDetector(
                      onTap: _showFilterBottomSheet,
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                            color: green, shape: BoxShape.circle),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(Icons.tune,
                                color: Colors.white, size: 20),
                            if (appliedFilters.isNotEmpty)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: CircleAvatar(
                                  radius: 6,
                                  backgroundColor: Colors.white,
                                  child: Text(
                                      appliedFilters.length.toString(),
                                      style: TextStyle(
                                          color: green,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                ),
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // SUGGESTIONS
            if (_showSuggestions && _searchController.text.trim().length >= 2)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8)
                      ],
                    ),
                    child: _suggestions.isEmpty
                        ? Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Text('No suggestions',
                          style: TextStyle(color: grey, fontSize: 13)),
                    )
                        : Column(
                      children: _suggestions
                          .map((s) => InkWell(
                        onTap: () => _applySuggestion(s),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              Icon(Icons.search,
                                  size: 16, color: grey),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _highlightMatch(
                                    s, _searchController.text.trim()),
                              ),
                            ],
                          ),
                        ),
                      ))
                          .toList(),
                    ),
                  ),
                ),
              ),

            // APPLIED FILTERS ROW
            if (appliedFilters.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: SizedBox(
                    height: 25,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Center(
                            child: Text('APPLIED:  ',
                                style: TextStyle(
                                    color: grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold))),
                        ...appliedFilters
                            .map((filter) => Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: _appliedChip(filter),
                        ))
                            .toList(),
                      ],
                    ),
                  ),
                ),
              ),

            // SAVE SEARCH + SAVED SEARCHES SHORTCUT
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _saveCurrentSearch,
                        icon: const Icon(Icons.bookmark_add_outlined, size: 19),
                        label: const Text('Save This Search'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: green,
                          backgroundColor: Colors.white,
                          side: BorderSide(color: green.withOpacity(0.35)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: _openSavedSearches,
                        tooltip: 'Saved Searches',
                        icon: Badge(
                          isLabelVisible: savedSearches.isNotEmpty,
                          label: Text('${savedSearches.length}'),
                          child:
                          Icon(Icons.bookmarks_outlined, color: green),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // CATEGORY CHIPS
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _categoryChip('All'),
                      _categoryChip('Outerwear'),
                      _categoryChip('Tops & Knits'),
                      _categoryChip('Denim & Pants'),
                    ],
                  ),
                ),
              ),
            ),

            // RECENT SEARCHES
            if (recentSearches.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.history, size: 16),
                                const SizedBox(width: 8),
                                const Text('Recent Searches',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14)),
                              ],
                            ),
                            GestureDetector(
                              onTap: () =>
                                  setState(() => recentSearches.clear()),
                              child: Text('Clear All',
                                  style: TextStyle(color: grey, fontSize: 11)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: recentSearches
                              .map((text) => _recentChip(text))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // TRENDING SECTION
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up,
                        color: Color(0xFFC7A968), size: 18),
                    const SizedBox(width: 5),
                    const Text('Trending:',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 10),
                    _trendingChip('Vintage Workwear'),
                    const SizedBox(width: 8),
                    _trendingChip('Ralph Lauren Knit'),
                  ],
                ),
              ),
            ),

            // RESULT HEADER
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hasKeyword
                                ? '${visible.length} results for "${_submittedQuery}"'
                                : '${visible.length} Pieces Found',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          if (hasKeyword && filterCount > 0)
                            Text('· $filterCount filters applied',
                                style: TextStyle(color: grey, fontSize: 11)),
                          if (!hasKeyword)
                            Text('Kathmandu, Lalitpur & Pokhara',
                                style: TextStyle(color: grey, fontSize: 11)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          const Icon(Icons.swap_vert, size: 14),
                          const SizedBox(width: 4),
                          Text('Newest First',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: textDark)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // PRODUCT GRID or EMPTY STATE
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: visible.isEmpty
                  ? SliverToBoxAdapter(child: _emptyState(hasKeyword))
                  : SliverGrid(
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _productCard(visible[index]),
                  childCount: visible.length,
                ),
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5))
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: green,
          unselectedItemColor: grey,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.eco_outlined), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Categories'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  // --- EMPTY STATE ---
  Widget _emptyState(bool hasKeyword) {
    final popular = ProductSearchService.instance.popularKeywords;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 32),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                  color: green.withOpacity(0.08), shape: BoxShape.circle),
              child: Icon(Icons.search_off, size: 40, color: green),
            ),
            const SizedBox(height: 16),
            Text(
              hasKeyword
                  ? 'No items found for "$_submittedQuery"'
                  : 'No items found',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold, color: textDark),
            ),
            const SizedBox(height: 8),
            Text(
              hasKeyword
                  ? (_hasActiveFilters
                  ? 'Nothing matches your keyword together with the current filters.'
                  : 'Try different keywords, check your spelling, or use a more general word.')
                  : 'Try adjusting your filters to see more items.',
              textAlign: TextAlign.center,
              style: TextStyle(color: grey, fontSize: 12, height: 1.4),
            ),
            if (hasKeyword && _hasActiveFilters) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _clearFiltersOnly,
                style: OutlinedButton.styleFrom(
                  foregroundColor: green,
                  side: BorderSide(color: green.withOpacity(0.4)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text('Clear filters'),
              ),
            ],
            if (hasKeyword) ...[
              const SizedBox(height: 20),
              Text('Popular searches',
                  style: TextStyle(
                      color: grey,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: popular
                    .map((k) => GestureDetector(
                  onTap: () => _applySuggestion(k),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7EADD),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(k,
                        style: TextStyle(
                            fontSize: 11, color: textDark)),
                  ),
                ))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // --- HIGHLIGHT MATCHING PART IN BOLD ---
  Widget _highlightMatch(String text, String query) {
    final q = query.toLowerCase();
    final lower = text.toLowerCase();
    final idx = lower.indexOf(q);
    if (idx < 0) {
      return Text(text,
          style: TextStyle(fontSize: 13, color: textDark),
          overflow: TextOverflow.ellipsis);
    }
    return RichText(
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: TextStyle(fontSize: 13, color: textDark),
        children: [
          TextSpan(text: text.substring(0, idx)),
          TextSpan(
            text: text.substring(idx, idx + q.length),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: text.substring(idx + q.length)),
        ],
      ),
    );
  }

  // --- HELPER WIDGETS (unchanged behaviour) ---

  Widget _appliedChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: const Color(0xFFF1F1E9),
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
              style: const TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () {
              setState(() {
                appliedFilters.remove(text);
                if (text.startsWith('Size:')) {
                  activeSizes.remove(text.replaceAll('Size: ', ''));
                }
                if (text.startsWith('Brand:')) {
                  activeBrands.remove(text.replaceAll('Brand: ', ''));
                }
                if (text.startsWith('Price:')) {
                  activeMinPrice = null;
                  activeMaxPrice = null;
                }
              });
            },
            child: const Icon(Icons.close, size: 12),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip(String text) {
    final isSelected = selectedCategory == text;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: () => setState(() => selectedCategory = text),
        child: Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? green : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: isSelected ? green : Colors.transparent),
          ),
          child: Text(text,
              style: TextStyle(
                  color: isSelected ? Colors.white : textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  Widget _recentChip(String text) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 6, top: 6, bottom: 6),
      decoration: BoxDecoration(
          color: const Color(0xFFF9F9F6),
          borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => _applySuggestion(text),
            child: Text(text, style: TextStyle(fontSize: 11, color: grey)),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => setState(() => recentSearches.remove(text)),
            child: Icon(Icons.close, size: 14, color: grey),
          ),
        ],
      ),
    );
  }

  Widget _trendingChip(String text) {
    return GestureDetector(
      onTap: () {
        _searchController.text = text;
        _submitSearch(text);
      },
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: const Color(0xFFE7EADD),
            borderRadius: BorderRadius.circular(20)),
        child: Text(text,
            style: TextStyle(fontSize: 11, color: textDark)),
      ),
    );
  }

  Widget _productCard(Map<String, dynamic> p) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    p['img'] as String,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                        color: Color(p['color'] as int),
                        child: const Center(
                            child: Icon(Icons.image_not_supported,
                                color: Colors.grey))),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12)),
                    child: Text(p['tag'] as String,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p['brand'] as String,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: textDark)),
                const SizedBox(height: 4),
                Text(p['name'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: textDark)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('NPR',
                            style: TextStyle(fontSize: 9, color: grey)),
                        Text('${p['price']}',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: textDark)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(p['old'] as String,
                            style: TextStyle(
                                fontSize: 10,
                                color: grey,
                                decoration: TextDecoration.lineThrough)),
                        Icon(Icons.shopping_bag_outlined,
                            size: 16, color: green),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- FILTER SHEET (UNCHANGED) ---
  void _showFilterBottomSheet() {
    Set<String> tempSizes = Set.from(activeSizes);
    Set<String> tempBrands = Set.from(activeBrands);
    final TextEditingController minController =
    TextEditingController(text: activeMinPrice?.toString() ?? '');
    final TextEditingController maxController =
    TextEditingController(text: activeMaxPrice?.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                  color: background,
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24))),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Filter',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        TextButton(
                          onPressed: () {
                            setModalState(() {
                              tempSizes.clear();
                              tempBrands.clear();
                              minController.clear();
                              maxController.clear();
                            });
                          },
                          child: Text('Reset',
                              style:
                              TextStyle(color: grey, fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _filterSection(
                              'Size',
                              ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
                              tempSizes,
                              setModalState),
                          const SizedBox(height: 20),
                          _filterSection(
                              'Brand',
                              ['Nike', 'Carhartt', 'Levi\'s', 'Champion'],
                              tempBrands,
                              setModalState),
                          const SizedBox(height: 20),
                          const Text('Price Range',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                  child: _priceInput(
                                      'Min', '0', minController)),
                              const SizedBox(width: 10),
                              Expanded(
                                  child: _priceInput(
                                      'Max', '20000', maxController)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            appliedFilters.clear();
                            activeSizes = tempSizes;
                            activeBrands = tempBrands;

                            activeMinPrice =
                                double.tryParse(minController.text);
                            activeMaxPrice =
                                double.tryParse(maxController.text);

                            for (var s in activeSizes) {
                              appliedFilters.add('Size: $s');
                            }
                            for (var b in activeBrands) {
                              appliedFilters.add('Brand: $b');
                            }
                            if (activeMinPrice != null ||
                                activeMaxPrice != null) {
                              appliedFilters.add(
                                  'Price: ${activeMinPrice ?? 0} - ${activeMaxPrice ?? 'Any'}');
                            }
                          });
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30))),
                        child: const Text('Apply Filters',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _filterSection(String title, List<String> options,
      Set<String> selectedSet, StateSetter setModalState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style:
            const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((opt) {
            final isSelected = selectedSet.contains(opt);
            return GestureDetector(
              onTap: () {
                setModalState(() {
                  if (isSelected) {
                    selectedSet.remove(opt);
                  } else {
                    selectedSet.add(opt);
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? green : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: isSelected ? green : Colors.grey.shade300),
                ),
                child: Text(opt,
                    style: TextStyle(
                        fontSize: 13,
                        color: isSelected ? Colors.white : textDark)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _priceInput(String label, String hint,
      TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: grey)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 13, color: grey),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}