import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../model/cart_item.dart';
import '../viewmodel/cart_view_model.dart';

class DeliveryOptionSelector extends StatelessWidget {
  const DeliveryOptionSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartViewModel.instance,
      builder: (context, child) {
        final cart = CartViewModel.instance;
        final current = cart.deliveryOption;

        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildOption(
                    title: 'Delivery',
                    subtitle: 'To your address',
                    price: 'From NPR 120',
                    isSelected: current == DeliveryOption.delivery,
                    onTap: () => cart.setDeliveryOption(DeliveryOption.delivery),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOption(
                    title: 'Pickup',
                    subtitle: 'From seller',
                    price: 'Free',
                    isSelected: current == DeliveryOption.pickup,
                    onTap: () => cart.setDeliveryOption(DeliveryOption.pickup),
                  ),
                ),
              ],
            ),
            if (current == DeliveryOption.delivery) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: cart.selectedLocation,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primaryGreen),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        int newFee = 120;
                        if (newValue == 'Lalitpur / Bhaktapur') newFee = 150;
                        if (newValue == 'Other Cities') newFee = 250;
                        cart.setLocation(newValue, newFee);
                      }
                    },
                    items: const [
                      DropdownMenuItem(
                        value: 'Kathmandu Valley',
                        child: Text('Kathmandu Valley (NPR 120)'),
                      ),
                      DropdownMenuItem(
                        value: 'Lalitpur / Bhaktapur',
                        child: Text('Lalitpur / Bhaktapur (NPR 150)'),
                      ),
                      DropdownMenuItem(
                        value: 'Other Cities',
                        child: Text('Other Cities (NPR 250)'),
                      ),
                    ],
                  ),
                ),
              ),
            ]
          ],
        );
      },
    );
  }

  Widget _buildOption({
    required String title,
    required String subtitle,
    required String price,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen.withAlpha(20) : Colors.white,
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isSelected ? AppColors.primaryGreen : Colors.black,
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle, size: 16, color: AppColors.primaryGreen),
              ],
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.grey)),
            const SizedBox(height: 8),
            Text(
              price,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: price == 'Free' ? AppColors.primaryGreen : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
