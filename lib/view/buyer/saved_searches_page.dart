import 'package:flutter/material.dart';
import '../../constants/colors.dart';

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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 19),
          color: AppColors.textDark,
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Saved Searches',
          style: TextStyle(
            color: AppColors.textDark,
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
              const Text(
                'Your searches, all in one place.',
                style: TextStyle(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen.withOpacity(0.09),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.bookmark_outline, color: AppColors.primaryGreen, size: 25),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.savedSearches.length}/10 Saved Searches',
                            style: const TextStyle(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 3),
                          const Text(
                            'Keep track of items you are looking for.',
                            style: TextStyle(color: AppColors.grey, fontSize: 11),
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
                  const Text(
                    'Your Saved Searches',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    '${widget.savedSearches.length} items',
                    style: const TextStyle(color: AppColors.grey, fontSize: 12),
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
                                        color: AppColors.primaryGreen.withOpacity(0.10),
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      child: const Icon(Icons.search, color: AppColors.primaryGreen),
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
                                            style: const TextStyle(
                                              color: AppColors.textDark,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            item['category']?.toString() ?? 'All categories',
                                            style: const TextStyle(color: AppColors.grey, fontSize: 12),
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
                                const Text(
                                  'APPLIED FILTERS',
                                  style: TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  item['filters']?.toString() ?? 'No additional filters',
                                  style: const TextStyle(color: AppColors.textDark, fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item['price']?.toString() ?? 'Any Price',
                                  style: const TextStyle(
                                    color: AppColors.primaryGreen,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 13),
                                Divider(color: Colors.grey.shade200, height: 1),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.notifications_none, size: 19, color: AppColors.primaryGreen),
                                    const SizedBox(width: 8),
                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Search Alerts',
                                            style: TextStyle(
                                              color: AppColors.textDark,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            'Get notified about new matches',
                                            style: TextStyle(color: AppColors.grey, fontSize: 10),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Switch(
                                      value: alertsOn,
                                      activeTrackColor: AppColors.primaryGreen,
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
          const Text(
            'Save a search from the search page and it will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
