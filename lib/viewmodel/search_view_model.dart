import 'dart:async';
import 'package:flutter/material.dart';

import '../repository/product_search_repository.dart';

class SearchViewModel extends ChangeNotifier {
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

  String get submittedQuery => _submittedQuery;
  List<String> get suggestions => _suggestions;
  bool get showSuggestions => _showSuggestions;

  List<Map<String, dynamic>> get products =>
      ProductSearchRepository.instance.allProducts;

  List<Map<String, dynamic>> get visibleProducts {
    final keywordFiltered = ProductSearchRepository.instance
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

  bool get hasActiveFilters =>
      selectedCategory != 'All' ||
      activeSizes.isNotEmpty ||
      activeBrands.isNotEmpty ||
      activeMinPrice != null ||
      activeMaxPrice != null;

  void onQueryChanged(String value, bool hasFocus) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      final trimmed = value.trim();
      if (trimmed.length < 2) {
        _suggestions = const [];
        _showSuggestions = false;
        notifyListeners();
        return;
      }
      _suggestions = ProductSearchRepository.instance.suggestions(trimmed);
      _showSuggestions = hasFocus;
      notifyListeners();
    });
  }

  void submitSearch(String value) {
    final trimmed = value.trim();
    _debounce?.cancel();
    _submittedQuery = trimmed;
    _showSuggestions = false;
    _suggestions = const [];
    if (trimmed.isNotEmpty) {
      saveSearch(trimmed);
    }
    notifyListeners();
  }

  void saveSearch(String query) {
    if (query.trim().isEmpty) return;
    recentSearches.removeWhere(
        (item) => item.toLowerCase() == query.trim().toLowerCase());
    recentSearches.insert(0, query.trim());
    if (recentSearches.length > 6) {
      recentSearches.removeLast();
    }
    notifyListeners();
  }

  void setCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  void clearKeyword() {
    _debounce?.cancel();
    _submittedQuery = '';
    _suggestions = const [];
    _showSuggestions = false;
    notifyListeners();
  }

  void clearFiltersOnly() {
    activeSizes = {};
    activeBrands = {};
    activeMinPrice = null;
    activeMaxPrice = null;
    appliedFilters.clear();
    notifyListeners();
  }

  void clearRecentSearches() {
    recentSearches.clear();
    notifyListeners();
  }

  void removeRecentSearch(String text) {
    recentSearches.remove(text);
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
