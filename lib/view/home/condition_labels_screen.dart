
import 'package:flutter/material.dart';

import '../feri_widgets.dart';

class ConditionLabelsScreen extends StatefulWidget {
  const ConditionLabelsScreen({super.key});

  @override
  State<ConditionLabelsScreen> createState() =>
      _ConditionLabelsScreenState();
}

class _ConditionLabelsScreenState
    extends State<ConditionLabelsScreen> {

  String selectedCondition = 'Like New';

  final List<String> conditions = [
    'New',
    'Like New',
    'Good',
    'Fair',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FeriColors.background,
      appBar: const FeriAppBar(title: 'Post Item'),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProductImage(height: 230),

            const FeriSectionTitle('Condition'),

            const Text(
              'Select the condition of your item.',
              style: TextStyle(color: FeriColors.muted),
            ),

            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: conditions.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (context, index) {
                final condition = conditions[index];
                final isSelected =
                    selectedCondition == condition;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCondition = condition;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? FeriColors.secondary
                          : Colors.white,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: isSelected
                            ? FeriColors.primary
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.checkroom_outlined,
                            color: FeriColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            condition,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const FeriSectionTitle('Description'),

            TextField(
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Tell buyers about your item...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            FeriButton(
              title: 'Next',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Selected condition: $selectedCondition',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

