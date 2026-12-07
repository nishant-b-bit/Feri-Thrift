
import 'package:flutter/material.dart';
import 'full_screen_image_viewer.dart';

class ProductImageGallery extends StatefulWidget {
  final List<String> images;

  const ProductImageGallery({
    super.key,
    required this.images,
  });

  @override
  State<ProductImageGallery> createState() =>
      _ProductImageGalleryState();
}

class _ProductImageGalleryState
    extends State<ProductImageGallery> {

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // Main image
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FullScreenImageViewer(
                  images: widget.images,
                  initialIndex: selectedIndex,
                ),
              ),
            );
          },

          child: SizedBox(
            height: 350,
            width: double.infinity,

            child: PageView.builder(
              itemCount: widget.images.length,

              onPageChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },

              itemBuilder: (context, index) {
                return Image.network(
                  widget.images[index],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.broken_image, size: 50),
                    );
                  },
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Image counter
        Text(
          '${selectedIndex + 1} / ${widget.images.length}',
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 12),

        // Thumbnail images
        SizedBox(
          height: 75,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.images.length,

            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },

                child: Container(
                  width: 70,
                  margin: const EdgeInsets.symmetric(horizontal: 5),

                  decoration: BoxDecoration(
                    border: Border.all(
                      color: selectedIndex == index
                          ? Colors.green
                          : Colors.grey.shade300,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),

                    child: Image.network(
                      widget.images[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
