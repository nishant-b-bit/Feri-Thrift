import 'package:feri_thrift/view/home/home%20page%20.dart';
import 'package:feri_thrift/view/product_details/product_gallery_screen.dart';
import 'package:feri_thrift/view/search/camera_search.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'view/authentication/signup_page.dart';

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