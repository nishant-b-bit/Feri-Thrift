import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/widgets/app_button.dart';
import 'package:feri_thrift/widgets/app_card.dart';
import 'package:feri_thrift/widgets/app_text_field.dart';
import 'package:feri_thrift/widgets/section_header.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedCategory = 'Outerwear';
  String _selectedCondition = 'Very Good';
  String _selectedSize = 'M';
  bool _enableSmartPrice = true;
  bool _acceptOffers = true;

  final List<String> _categories = [
    'Outerwear',
    'Tops & Sweaters',
    'Dresses & Skirts',
    'Pants & Denim',
    'Footwear',
    'Accessories',
  ];

  final List<String> _conditions = [
    'Brand New with Tags',
    'Like New',
    'Very Good',
    'Good',
    'Fair / Vintage Distressed',
  ];

  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL', 'One Size'];

  @override
  void dispose() {
    _titleController.dispose();
    _brandController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          'Create New Listing',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Draft saved successfully!')),
              );
            },
            child: const Text(
              'Save Draft',
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'PHOTOS (UP TO 6)'),
              const SizedBox(height: 8),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildAddPhotoButton(isMain: true),
                    const SizedBox(width: 8),
                    _buildAddPhotoButton(label: 'Back View'),
                    const SizedBox(width: 8),
                    _buildAddPhotoButton(label: 'Tag / Label'),
                    const SizedBox(width: 8),
                    _buildAddPhotoButton(label: 'Flaw / Detail'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const SectionHeader(title: 'ITEM DETAILS'),
              const SizedBox(height: 12),

              AppTextField(
                controller: _titleController,
                label: 'Title',
                hint: 'e.g. 90s Vintage Corduroy Oversized Jacket',
                validator: (val) => val == null || val.isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: AppDropdownField(
                      label: 'Category',
                      value: _selectedCategory,
                      items: _categories,
                      onChanged: (val) => setState(() => _selectedCategory = val!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      controller: _brandController,
                      label: 'Brand',
                      hint: 'e.g. Thrift / Levi\'s',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: AppDropdownField(
                      label: 'Condition',
                      value: _selectedCondition,
                      items: _conditions,
                      onChanged: (val) => setState(() => _selectedCondition = val!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppDropdownField(
                      label: 'Size',
                      value: _selectedSize,
                      items: _sizes,
                      onChanged: (val) => setState(() => _selectedSize = val!),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              AppTextField(
                controller: _descriptionController,
                label: 'Description',
                hint: 'Describe fabric, condition, measurements, and style details...',
                maxLines: 4,
              ),

              const SizedBox(height: 24),

              const SectionHeader(title: 'PRICING & OFFERS'),
              const SizedBox(height: 12),

              AppTextField(
                controller: _priceController,
                label: 'Listing Price (\$)',
                hint: '0.00',
                keyboardType: TextInputType.number,
                prefixIcon: Icons.attach_money,
                validator: (val) => val == null || val.isEmpty ? 'Price is required' : null,
              ),

              const SizedBox(height: 12),

              AppCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    SwitchListTile(
                      activeThumbColor: AppColors.primary,
                      contentPadding: EdgeInsets.zero,
                      title: const Row(
                        children: [
                          Icon(Icons.auto_awesome, color: AppColors.accent, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Enable Smart Price AI',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ],
                      ),
                      subtitle: const Text(
                        'Automatically adjusts price weekly based on market demand.',
                        style: TextStyle(fontSize: 12, color: AppColors.muted),
                      ),
                      value: _enableSmartPrice,
                      onChanged: (val) => setState(() => _enableSmartPrice = val),
                    ),
                    const Divider(),
                    SwitchListTile(
                      activeThumbColor: AppColors.primary,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Accept Buyer Offers',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      subtitle: const Text(
                        'Allow buyers to submit custom offer prices.',
                        style: TextStyle(fontSize: 12, color: AppColors.muted),
                      ),
                      value: _acceptOffers,
                      onChanged: (val) => setState(() => _acceptOffers = val),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              AppPrimaryButton(
                label: 'Publish Listing',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Listing published successfully!'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddPhotoButton({bool isMain = false, String? label}) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isMain ? AppColors.accent : AppColors.chip,
          width: isMain ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isMain ? Icons.camera_alt : Icons.add_a_photo_outlined,
              color: isMain ? AppColors.accent : AppColors.muted,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              isMain ? 'Main Cover' : (label ?? 'Add Cover'),
              style: TextStyle(
                fontSize: 11,
                fontWeight: isMain ? FontWeight.bold : FontWeight.normal,
                color: isMain ? AppColors.accent : AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
