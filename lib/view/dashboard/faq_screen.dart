
import 'package:flutter/material.dart';
import '../../widgets/feri_widgets.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  static const primary = FeriColors.primary;
  static const background = FeriColors.background;
  static const cardColor = FeriColors.cardColor;

  final TextEditingController _searchController =
  TextEditingController();

  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'General',
    'Account',
    'Buying',
    'Selling',
    'Orders',
    'Payments',
    'Safety',
  ];

  final List<Map<String, String>> questions = [
    {
      'category': 'General',
      'question': 'What is Feri Thrift?',
      'answer':
      'Feri Thrift is an online thrift marketplace where '
          'users can discover, buy, and sell pre-loved items.',
    },
    {
      'category': 'General',
      'question': 'How does Feri Thrift work?',
      'answer':
      'Buyers can explore available listings and contact '
          'sellers to purchase items. Sellers can create listings '
          'and manage their products through their dashboard.',
    },
    {
      'category': 'Account',
      'question': 'How do I create an account?',
      'answer':
      'Open the registration screen, enter your required '
          'information, and follow the registration process '
          'to create your Feri Thrift account.',
    },
    {
      'category': 'Account',
      'question': 'How can I reset my password?',
      'answer':
      'Go to the login screen and select Forgot Password. '
          'Follow the instructions to reset your password.',
    },
    {
      'category': 'Buying',
      'question': 'How do I purchase an item?',
      'answer':
      'Browse the marketplace, select a product you like, '
          'and contact the seller through the in-app chat '
          'to discuss the purchase.',
    },
    {
      'category': 'Buying',
      'question': 'Can I contact a seller before buying?',
      'answer':
      'Yes. You can use the in-app messaging feature '
          'to ask questions about a product before making '
          'a purchase.',
    },
    {
      'category': 'Buying',
      'question': 'Can I report a suspicious seller?',
      'answer':
      'Yes. Open the reporting feature, select Seller, '
          'choose a reason, and provide details about the issue. '
          'The administration team can review your report.',
    },
    {
      'category': 'Selling',
      'question': 'How do I sell an item?',
      'answer':
      'Open your seller dashboard and create a new listing. '
          'Add product images, a title, description, price, '
          'and other required information.',
    },
    {
      'category': 'Selling',
      'question': 'How do I edit my product listing?',
      'answer':
      'Go to your seller dashboard, open your listings, '
          'select the product you want to update, and edit '
          'its available information.',
    },
    {
      'category': 'Selling',
      'question': 'Why should I verify my seller account?',
      'answer':
      'Seller verification helps establish trust within '
          'the marketplace and allows buyers to identify '
          'verified sellers.',
    },
    {
      'category': 'Orders',
      'question': 'How can I track my order?',
      'answer':
      'Visit the orders section in your buyer dashboard '
          'to check the available order information and status.',
    },
    {
      'category': 'Orders',
      'question': 'What should I do if there is a problem '
          'with my order?',
      'answer':
      'Contact the seller through in-app chat to discuss '
          'the issue. You can also contact the appropriate '
          'support channel if further assistance is required.',
    },
    {
      'category': 'Payments',
      'question': 'What payment methods are supported?',
      'answer':
      'Available payment methods depend on the payment '
          'options implemented in Feri Thrift. Check the '
          'checkout information for currently supported methods.',
    },
    {
      'category': 'Safety',
      'question': 'How does Feri protect my personal information?',
      'answer':
      'Feri aims to protect personal information by '
          'restricting public access to sensitive details '
          'such as personal contact information and addresses.',
    },
    {
      'category': 'Safety',
      'question': 'How can I report a suspicious listing?',
      'answer':
      'Open the reporting screen, select Listing, '
          'choose an appropriate reason, and describe '
          'the issue. The administration team can review it.',
    },
  ];

  List<Map<String, String>> get filteredQuestions {
    final searchText = _searchController.text.toLowerCase();

    return questions.where((item) {
      final matchesCategory =
          selectedCategory == 'All' ||
              item['category'] == selectedCategory;

      final matchesSearch =
          item['question']!.toLowerCase().contains(searchText) ||
              item['answer']!.toLowerCase().contains(searchText);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredQuestions;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: primary,
        elevation: 0,
        title: const Text(
          'Help & FAQ',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Header

          const Text(
            'How can we help you?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: primary,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Find answers to common questions about '
                'using Feri Thrift.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 22),

          // Search Bar

          TextField(
            controller: _searchController,
            onChanged: (_) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Search for questions...',
              hintStyle: const TextStyle(
                fontSize: 13,
                color: Colors.black45,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: primary,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.close),
              )
                  : null,
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: primary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Categories

          const Text(
            'Browse by Category',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((category) {
                final isSelected =
                    selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: primary,
                    backgroundColor: cardColor,
                    showCheckmark: false,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 24),

          // Questions Heading

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                '${filtered.length} questions',
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // FAQ List

          if (filtered.isEmpty)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 40,
                    color: primary,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'No questions found',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Try searching with a different keyword.',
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
            ...filtered.map((item) {
              return _faqItem(item);
            }),

          const SizedBox(height: 25),

          // Contact Support

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.support_agent,
                  color: primary,
                  size: 34,
                ),

                const SizedBox(height: 10),

                const Text(
                  'Still need help?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Cannot find the answer you are looking for? '
                      'Contact our support team for assistance.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Contact support feature will be available soon.',
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.mail_outline,
                      size: 18,
                    ),
                    label: const Text('Contact Support'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primary,
                      side: const BorderSide(
                        color: primary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Expandable FAQ Item

  Widget _faqItem(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 5,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            15,
            0,
            15,
            16,
          ),
          leading: const Icon(
            Icons.help_outline,
            color: primary,
            size: 21,
          ),
          title: Text(
            item['question']!,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: primary,
            ),
          ),
          iconColor: primary,
          collapsedIconColor: primary,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item['answer']!,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
