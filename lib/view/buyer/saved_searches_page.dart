import 'package:flutter/material.dart';

class SavedSearchesPage extends StatefulWidget {
  final List<Map<String, dynamic>> savedSearches;

  const SavedSearchesPage({
    super.key,
    required this.savedSearches,
  });

  @override
  State<SavedSearchesPage> createState() => _SavedSearchesPageState();
}

class _SavedSearchesPageState extends State<SavedSearchesPage> {
  final Color green = const Color(0xFF15583F);
  final Color background = const Color(0xFFFAFAF3);
  final Color textDark = const Color(0xFF171717);
  final Color grey = const Color(0xFF60717A);

  void _deleteSearch(int index) {
    setState(() {
      widget.savedSearches.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Saved search deleted.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleAlert(int index, bool value) {
    setState(() {
      widget.savedSearches[index]['alerts'] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 19),
          color: textDark,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Saved Searches',
          style: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your searches, all in one place.',
                style: TextStyle(color: grey, fontSize: 14),
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: green.withOpacity(0.09),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bookmark_outline, color: green, size: 25),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.savedSearches.length}/10 Saved Searches',
                            style: TextStyle(
                              color: textDark,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Keep track of items you are looking for.',
                            style: TextStyle(color: grey, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Saved Searches',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  Text(
                    '${widget.savedSearches.length} items',
                    style: TextStyle(color: grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Expanded(
                child: widget.savedSearches.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                  itemCount: widget.savedSearches.length,
                  itemBuilder: (context, index) {
                    final item = widget.savedSearches[index];
                    final alertsOn = item['alerts'] == true;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 42,
                                width: 42,
                                decoration: BoxDecoration(
                                  color: green.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(Icons.search, color: green),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['title']?.toString() ?? 'Saved search',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: textDark,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item['category']?.toString() ?? 'All categories',
                                      style: TextStyle(color: grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => _deleteSearch(index),
                                tooltip: 'Delete search',
                                icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Text(
                            'APPLIED FILTERS',
                            style: TextStyle(
                              color: grey,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            item['filters']?.toString() ?? 'No additional filters',
                            style: TextStyle(color: textDark, fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item['price']?.toString() ?? 'Any Price',
                            style: TextStyle(
                              color: green,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 13),
                          Divider(color: Colors.grey.shade200, height: 1),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.notifications_none, size: 19, color: green),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Search Alerts',
                                      style: TextStyle(
                                        color: textDark,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      'Get notified about new matches',
                                      style: TextStyle(color: grey, fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: alertsOn,
                                activeColor: green,
                                onChanged: (value) => _toggleAlert(index, value),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item['date']?.toString() ?? 'Saved recently',
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_border, size: 65, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text(
            'No Saved Searches Yet',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Save a search from the search page and it will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
