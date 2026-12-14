import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color primaryGreen = Color(0xFF15583F);
const Color backgroundCream = Color(0xFFFAFAF3);
const Color darkText = Color(0xFF171717);
const Color greyText = Color(0xFF60717A);

class ShareListingScreen extends StatefulWidget {
  const ShareListingScreen({super.key});

  @override
  State<ShareListingScreen> createState() => _ShareListingScreenState();
}

class _ShareListingScreenState extends State<ShareListingScreen> {
  bool isSold = false;

  final String productName = 'Vintage Denim Jacket';
  final String productPrice = 'Rs. 1,200';
  final String productLink = 'https://ferithrift.app/item/001';

  void showShareOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: backgroundCream,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 4,
                    width: 42,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                const Text(
                  'Share this listing',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 16),

                // Shared product preview
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/vj.png',
                          height: 78,
                          width: 78,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 78,
                              width: 78,
                              color: const Color(0xFFE8EDE8),
                              child: const Icon(
                                Icons.checkroom_outlined,
                                size: 35,
                                color: primaryGreen,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: darkText,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              productPrice,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: primaryGreen,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              isSold ? 'Sold' : 'Available',
                              style: TextStyle(
                                fontSize: 12,
                                color: isSold ? Colors.red : primaryGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),
                const Text(
                  'Share using',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 18),

                // --- UPDATED SHARE OPTIONS ---
                Wrap(
                  spacing: 15,
                  runSpacing: 18,
                  children: [
                    // 1. Copy Link (Kept as Icon)
                    _buildShareOption(
                      icon: Icons.copy,
                      label: 'Copy link',
                      onTap: () async {
                        await Clipboard.setData(
                          ClipboardData(text: productLink),
                        );
                        if (!mounted) return;
                        Navigator.pop(bottomSheetContext);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Product link copied!')),
                        );
                      },
                    ),

                    // 2. WhatsApp (Using w.png)
                    _buildShareOption(
                      imagePath: 'assets/images/w.png',
                      label: 'WhatsApp',
                      onTap: () => showPreview(bottomSheetContext, 'WhatsApp'),
                    ),

                    // 3. Messenger (Using m.png)
                    _buildShareOption(
                      imagePath: 'assets/images/m.png',
                      label: 'Messenger',
                      onTap: () => showPreview(bottomSheetContext, 'Messenger'),
                    ),

                    // 4. Instagram (Using i.png)
                    _buildShareOption(
                      imagePath: 'assets/images/i.png',
                      label: 'Instagram',
                      onTap: () => showPreview(bottomSheetContext, 'Instagram'),
                    ),

                    // "More" option has been removed as requested
                  ],
                ),

                const SizedBox(height: 22),
                const Row(
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 16,
                      color: greyText,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your phone number and exact address will not be shared.',
                        style: TextStyle(
                          fontSize: 12,
                          color: greyText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- UPDATED HELPER FUNCTION ---
  // Now accepts either an Icon OR an Image path
  Widget _buildShareOption({
    IconData? icon,
    String? imagePath,
    required String label,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 76,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            Container(
              height: 54,
              width: 54,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              // Checks if an image path is provided. If yes, show image. If no, show icon.
              child: imagePath != null
                  ? Padding(
                padding: const EdgeInsets.all(12.0), // Adjust padding to fit logo nicely
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback icon just in case the image isn't found
                    return const Icon(
                      Icons.image_not_supported_outlined,
                      color: primaryGreen,
                      size: 25,
                    );
                  },
                ),
              )
                  : Icon(
                icon,
                color: primaryGreen,
                size: 25,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: darkText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showPreview(BuildContext sheetContext, String appName) {
    Navigator.pop(sheetContext);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$appName sharing is a UI preview.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundCream,
      appBar: AppBar(
        backgroundColor: backgroundCream,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'FERI THRIFT',
          style: TextStyle(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        iconTheme: const IconThemeData(color: darkText),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Product Details',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            const SizedBox(height: 18),

            // Main Image
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/images/vj.png',
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 280,
                    color: const Color(0xFFE8EDE8),
                    child: const Icon(
                      Icons.checkroom_outlined,
                      color: primaryGreen,
                      size: 90,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            Text(
              productName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              productPrice,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  isSold ? Icons.cancel_outlined : Icons.check_circle_outline,
                  color: isSold ? Colors.red : primaryGreen,
                  size: 18,
                ),
                const SizedBox(width: 7),
                Text(
                  isSold ? 'Sold / Unavailable' : 'Available',
                  style: TextStyle(
                    color: isSold ? Colors.red : primaryGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Share button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: showShareOptions,
                icon: const Icon(Icons.share_outlined),
                label: const Text(
                  'Share Listing',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Demo control to preview Sold state
            Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    isSold = !isSold;
                  });
                },
                child: Text(
                  isSold
                      ? 'Preview Available State'
                      : 'Preview Sold State',
                  style: const TextStyle(
                    color: primaryGreen,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}