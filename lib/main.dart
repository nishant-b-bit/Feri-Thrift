import 'package:flutter/material.dart';

import 'constants/colors.dart';
import 'view/buyer/checkout_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Feri Thrift',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryGreen,
        fontFamily: 'Roboto',
      ),
      home: const CheckoutPage(),
    );
  }
}
