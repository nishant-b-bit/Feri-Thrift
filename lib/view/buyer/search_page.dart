import 'dart:async';

import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../services/product_search_service.dart';
import '../../widgets/custom_button.dart';
import 'saved_searches_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  String _submittedQuery = '';
  List<String> _suggestions = const [];
  Timer? _debounce;
  bool _showSuggestions = false;


  List<String> appliedFilters = [];


  Set<String> activeSizes = {};
  Set<String> activeBrands = {};
  double? activeMinPrice;
  double? activeMaxPrice;


  String selectedCategory = 'All';


  List<String> recentSearches = [];


  final List<Map<String, dynamic>> savedSearches = [];

  List<Map<String, dynamic>> get products =>
      ProductSearchService.instance.allProducts;

  List<Map<String, dynamic>> get _visibleProducts {
    final keywordFiltered = ProductSearchService.instance
        .searchByKeyword(products, _submittedQuery);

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

  void _saveSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      recentSearches.removeWhere(
          (item) => item.toLowerCase() == query.trim().toLowerCase());
      recentSearches.insert(0, query.trim());
      if (recentSearches.length > 6) {
        recentSearches.removeLast();
      }
    });
  }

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

    final alreadySaved = savedSearches.any(
        (item) => item['title'] == title && item['filters'] == filterText);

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

  void _onQueryChanged(String value) {
    setState(() {});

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
    final filterCount =
        appliedFilters.length + (selectedCategory != 'All' ? 1 : 0);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        toolbarHeight: 70,
        leadingWidth: 70,
        leading: const Padding(
          padding: EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.eco, color: AppColors.primaryGreen)),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Feri Thrift',
                style: TextStyle(
                    color: AppColors.primaryGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text('KATHMANDU •\nCONSCIOUS',
                style: TextStyle(
                    color: AppColors.grey,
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
                backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
                child: const Icon(Icons.person, color: AppColors.primaryGreen, size: 20)),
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
                            hintStyle: const TextStyle(color: AppColors.grey, fontSize: 14),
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
                    GestureDetector(
                      onTap: _showFilterBottomSheet,
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: const BoxDecoration(
                            color: AppColors.primaryGreen, shape: BoxShape.circle),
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
                                      style: const TextStyle(
                                          color: AppColors.primaryGreen,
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
                        ? const Padding(
                            padding: EdgeInsets.all(14.0),
                            child: Text('No suggestions',
                                style: TextStyle(color: AppColors.grey, fontSize: 13)),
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
                                            const Icon(Icons.search,
                                                size: 16, color: AppColors.grey),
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


            if (appliedFilters.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: SizedBox(
                    height: 25,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        const Center(
                            child: Text('APPLIED:  ',
                                style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold))),
                        ...appliedFilters.map((filter) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: _appliedChip(filter),
                            )),
                      ],
                    ),
                  ),
                ),
              ),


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
                          foregroundColor: AppColors.primaryGreen,
                          backgroundColor: Colors.white,
                          side: BorderSide(color: AppColors.primaryGreen.withOpacity(0.35)),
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
                              const Icon(Icons.bookmarks_outlined, color: AppColors.primaryGreen),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),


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
                            const Row(
                              children: [
                                Icon(Icons.history, size: 16),
                                SizedBox(width: 8),
                                Text('Recent Searches',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14)),
                              ],
                            ),
                            GestureDetector(
                              onTap: () =>
                                  setState(() => recentSearches.clear()),
                              child: const Text('Clear All',
                                  style: TextStyle(color: AppColors.grey, fontSize: 11)),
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


            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up,
                        color: AppColors.accentGold, size: 18),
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
                                ? '${visible.length} results for "$_submittedQuery"'
                                : '${visible.length} Pieces Found',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          if (hasKeyword && filterCount > 0)
                            Text('· $filterCount filters applied',
                                style: const TextStyle(color: AppColors.grey, fontSize: 11)),
                          if (!hasKeyword)
                            const Text('Kathmandu, Lalitpur & Pokhara',
                                style: TextStyle(color: AppColors.grey, fontSize: 11)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Row(
                        children: [
                          Icon(Icons.swap_vert, size: 14),
                          SizedBox(width: 4),
                          Text('Newest First',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),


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
          selectedItemColor: AppColors.primaryGreen,
          unselectedItemColor: AppColors.grey,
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
                  color: AppColors.primaryGreen.withOpacity(0.08), shape: BoxShape.circle),
              child: const Icon(Icons.search_off, size: 40, color: AppColors.primaryGreen),
            ),
            const SizedBox(height: 16),
            Text(
              hasKeyword
                  ? 'No items found for "$_submittedQuery"'
                  : 'No items found',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 8),
            Text(
              hasKeyword
                  ? (_hasActiveFilters
                      ? 'Nothing matches your keyword together with the current filters.'
                      : 'Try different keywords, check your spelling, or use a more general word.')
                  : 'Try adjusting your filters to see more items.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.grey, fontSize: 12, height: 1.4),
            ),
            if (hasKeyword && _hasActiveFilters) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _clearFiltersOnly,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryGreen,
                  side: BorderSide(color: AppColors.primaryGreen.withOpacity(0.4)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text('Clear filters'),
              ),
            ],
            if (hasKeyword) ...[
              const SizedBox(height: 20),
              const Text('Popular searches',
                  style: TextStyle(
                      color: AppColors.grey,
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
                              color: AppColors.logoBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(k,
                                style: const TextStyle(
                                    fontSize: 11, color: AppColors.textDark)),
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

  Widget _highlightMatch(String text, String query) {
    final q = query.toLowerCase();
    final lower = text.toLowerCase();
    final idx = lower.indexOf(q);
    if (idx < 0) {
      return Text(text,
          style: const TextStyle(fontSize: 13, color: AppColors.textDark),
          overflow: TextOverflow.ellipsis);
    }
    return RichText(
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: AppColors.textDark),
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

  Widget _appliedChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: AppColors.lightGrey,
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
            color: isSelected ? AppColors.primaryGreen : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: isSelected ? AppColors.primaryGreen : Colors.transparent),
          ),
          child: Text(text,
              style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textDark,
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
          color: AppColors.chipBg,
          borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => _applySuggestion(text),
            child: Text(text, style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => setState(() => recentSearches.remove(text)),
            child: const Icon(Icons.close, size: 14, color: AppColors.grey),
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
            color: AppColors.logoBg,
            borderRadius: BorderRadius.circular(20)),
        child: Text(text,
            style: const TextStyle(fontSize: 11, color: AppColors.textDark)),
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
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: AppColors.textDark)),
                const SizedBox(height: 4),
                Text(p['name'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('NPR',
                            style: TextStyle(fontSize: 9, color: AppColors.grey)),
                        Text('${p['price']}',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(p['old'] as String,
                            style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.grey,
                                decoration: TextDecoration.lineThrough)),
                        const Icon(Icons.shopping_bag_outlined,
                            size: 16, color: AppColors.primaryGreen),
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
              decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24))),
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
                          child: const Text('Reset',
                              style:
                                  TextStyle(color: AppColors.grey, fontSize: 13)),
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
                    child: CustomButton(
                      text: 'Apply Filters',
                      height: 55,
                      borderRadius: 30,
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
                  color: isSelected ? AppColors.primaryGreen : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: isSelected ? AppColors.primaryGreen : Colors.grey.shade300),
                ),
                child: Text(opt,
                    style: TextStyle(
                        fontSize: 13,
                        color: isSelected ? Colors.white : AppColors.textDark)),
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
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: AppColors.grey),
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
