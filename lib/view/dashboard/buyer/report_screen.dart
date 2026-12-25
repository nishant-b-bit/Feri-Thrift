
import 'package:flutter/material.dart';
import '../../../widgets/feri_widgets.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  static const primary = FeriColors.primary;
  static const background = FeriColors.background;
  static const cardColor = FeriColors.cardColor;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _targetController =
  TextEditingController();

  final TextEditingController _descriptionController =
  TextEditingController();

  String _reportType = 'Seller';

  String? _selectedReason;

  final List<String> _sellerReasons = [
    'Suspicious seller activity',
    'Fake or misleading profile',
    'Scam or fraudulent behavior',
    'Harassment or inappropriate behavior',
    'Other',
  ];

  final List<String> _listingReasons = [
    'Fake or misleading listing',
    'Prohibited item',
    'Counterfeit product',
    'Incorrect product information',
    'Suspicious pricing',
    'Other',
  ];

  @override
  void dispose() {
    _targetController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitReport() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Report submitted successfully!',
        ),
        backgroundColor: primary,
        behavior: SnackBarBehavior.floating,
      ),
    );

    _targetController.clear();
    _descriptionController.clear();

    setState(() {
      _selectedReason = null;
      _reportType = 'Seller';
    });
  }

  @override
  Widget build(BuildContext context) {
    final reasons = _reportType == 'Seller'
        ? _sellerReasons
        : _listingReasons;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: primary,
        elevation: 0,
        title: const Text(
          'Report',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            // Header

            const Text(
              'Report an Issue',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Help us keep Feri Thrift safe. '
                  'Report suspicious sellers or listings '
                  'that violate our marketplace guidelines.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            // Report Type

            const Text(
              'What would you like to report?',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _reportTypeCard(
                    title: 'Seller',
                    subtitle: 'Report a user',
                    icon: Icons.person_outline,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _reportTypeCard(
                    title: 'Listing',
                    subtitle: 'Report a product',
                    icon: Icons.inventory_2_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Target Information

            Text(
              _reportType == 'Seller'
                  ? 'Seller Information'
                  : 'Listing Information',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextFormField(
              controller: _targetController,
              decoration: InputDecoration(
                hintText: _reportType == 'Seller'
                    ? 'Enter seller username'
                    : 'Enter listing title or ID',
                prefixIcon: Icon(
                  _reportType == 'Seller'
                      ? Icons.person_outline
                      : Icons.inventory_2_outlined,
                  color: primary,
                ),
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
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter the information';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // Reason

            const Text(
              'Reason for Reporting',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              initialValue: _selectedReason,
              isExpanded: true,
              decoration: InputDecoration(
                hintText: 'Select a reason',
                prefixIcon: const Icon(
                  Icons.flag_outlined,
                  color: primary,
                ),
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
              items: reasons.map((reason) {
                return DropdownMenuItem<String>(
                  value: reason,
                  child: Text(
                    reason,
                    style: const TextStyle(fontSize: 13),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedReason = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a reason';
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            // Description

            const Text(
              'Additional Details',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Please explain why you are reporting this '
                  'seller or listing.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 10),

            TextFormField(
              controller: _descriptionController,
              maxLines: 5,
              maxLength: 500,
              decoration: InputDecoration(
                hintText: 'Describe the issue here...',
                hintStyle: const TextStyle(
                  color: Colors.black38,
                  fontSize: 13,
                ),
                filled: true,
                fillColor: cardColor,
                alignLabelWithHint: true,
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
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please describe the issue';
                }

                if (value.trim().length < 10) {
                  return 'Please provide at least 10 characters';
                }

                return null;
              },
            ),

            const SizedBox(height: 20),

            // Information Card

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: primary,
                    size: 22,
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      'Your report will be reviewed by '
                          'the Feri administration team. '
                          'Please provide accurate information '
                          'to help us investigate the issue.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Submit Button

            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _submitReport,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.flag_outlined, size: 19),
                    SizedBox(width: 8),
                    Text(
                      'Submit Report',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Report Type Selection Card

  Widget _reportTypeCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _reportType == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          _reportType = title;
          _selectedReason = null;
          _targetController.clear();
        });
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE5EBE5) : cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? primary : Colors.transparent,
            width: 1.3,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: primary,
              size: 28,
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: primary,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 8),

            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: primary,
              size: 19,
            ),
          ],
        ),
      ),
    );
  }
}
