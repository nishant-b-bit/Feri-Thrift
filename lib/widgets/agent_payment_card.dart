import 'package:flutter/material.dart';

import '../constants/colors.dart';

class AgentPaymentCard extends StatefulWidget {
  final int amount;

  const AgentPaymentCard({
    super.key,
    required this.amount,
  });

  @override
  State<AgentPaymentCard> createState() => _AgentPaymentCardState();
}

class _AgentPaymentCardState extends State<AgentPaymentCard> {
  final _refController = TextEditingController();

  String _formatMoney(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if ((str.length - i) % 3 == 0 && i != 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return 'NPR $buffer';
  }

  @override
  void dispose() {
    _refController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade300, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withAlpha(20),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.storefront, color: Colors.orange.shade800, size: 22),
              const SizedBox(width: 8),
              Text(
                'Agent Counter / Bank Deposit',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.orange.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _infoRow('Bank Name', 'Nabil Bank / Global IME'),
                const SizedBox(height: 6),
                _infoRow('Account Name', 'FERI THRIFT PVT. LTD.'),
                const SizedBox(height: 6),
                _infoRow('Account Number', '01201017500123'),
                const SizedBox(height: 6),
                _infoRow('Agent ID (eSewa/Khalti)', 'AGENT-984100'),
                const SizedBox(height: 8),
                Divider(color: Colors.orange.shade200),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Payable:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text(_formatMoney(widget.amount), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.orange.shade900)),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Deposit Reference / Voucher ID',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: TextField(
              controller: _refController,
              decoration: const InputDecoration(
                hintText: 'Enter Voucher/Agent Slip No.',
                hintStyle: TextStyle(color: AppColors.hintGrey, fontSize: 12),
                prefixIcon: Icon(Icons.receipt_long, color: AppColors.primaryGreen, size: 18),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'ⓘ Visit any local eSewa/Khalti agent counter or bank branch to make a cash deposit using the account details above.',
            style: TextStyle(fontSize: 11, color: AppColors.grey, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textDark)),
      ],
    );
  }
}
