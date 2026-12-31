import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../widgets/logout_confirm_dialog.dart';
import '../Dashboard/seller/seller_dashboard_screen.dart';
import 'address_book_page.dart';
import 'notification_settings_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isLoggingOut = false;
  bool _isSellerMode = false;

  Future<void> _handleLogout() async {
    final confirmed = await showLogoutConfirmDialog(context);
    if (!confirmed) return;

    setState(() => _isLoggingOut = true);
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() => _isLoggingOut = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logged out successfully! Redirecting to login...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Settings & Profile', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.logoBg,
                    child: Icon(Icons.person, size: 30, color: AppColors.primaryGreen),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Pemba Sherpa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('pemba@example.com', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Account & Seller Mode',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primaryGreen.withAlpha(40)),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: Icon(
                      _isSellerMode ? Icons.storefront : Icons.shopping_bag_outlined,
                      color: AppColors.primaryGreen,
                    ),
                    title: Text(
                      _isSellerMode ? 'Seller Mode Active' : 'Seller Mode',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    subtitle: Text(
                      _isSellerMode
                          ? 'Switch to manage listings & sales'
                          : 'Turn on to switch from Buyer to Seller view',
                      style: const TextStyle(fontSize: 11, color: AppColors.grey),
                    ),
                    value: _isSellerMode,
                    activeTrackColor: AppColors.primaryGreen,
                    onChanged: (val) {
                      setState(() => _isSellerMode = val);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(val ? 'Seller Mode Enabled' : 'Buyer Mode Enabled'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  _buildDivider(),
                  ListTile(
                    leading: const Icon(Icons.storefront_outlined, color: AppColors.primaryGreen),
                    title: const Text(
                      'Go to Merchant Hub',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryGreen),
                    ),
                    subtitle: const Text(
                      'Manage listings, orders, earnings & analytics',
                      style: TextStyle(fontSize: 11, color: AppColors.grey),
                    ),
                    trailing: const Icon(Icons.chevron_right, size: 20, color: AppColors.primaryGreen),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SellerDashboardScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Preferences & Help',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 8),

            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _buildTile(
                    Icons.notifications_none,
                    'Notifications',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const NotificationSettingsPage()),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildTile(
                    Icons.location_on_outlined,
                    'Addresses',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddressBookPage()),
                      );
                    },
                  ),
                  _buildDivider(),
                  _buildTile(Icons.dark_mode_outlined, 'Appearance'),
                  _buildDivider(),
                  _buildTile(Icons.help_outline, 'Help & FAQ'),
                  _buildDivider(),
                  _buildTile(Icons.delete_outline, 'Delete account', isRed: true),
                ],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                onPressed: _isLoggingOut ? null : _handleLogout,
                icon: _isLoggingOut
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red))
                    : const Icon(Icons.logout, color: Colors.red),
                label: Text(
                    _isLoggingOut ? 'Logging out...' : 'Log out',
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(IconData icon, String title, {bool isRed = false, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: isRed ? Colors.red : Colors.grey.shade600),
      title: Text(title, style: TextStyle(color: isRed ? Colors.red : Colors.black, fontSize: 14, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: Colors.grey.shade100, indent: 50);
  }
}
