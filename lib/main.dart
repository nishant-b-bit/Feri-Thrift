import 'package:flutter/material.dart';
import 'package:feri_thrift/view/product_details/product_gallery_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:ProductGalleryScreen(),
    );
  }
}