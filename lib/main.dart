import 'package:feri_thrift/view/Dashboard/seller/Analytics/seller_analytics_screen.dart';
import 'package:feri_thrift/view/Dashboard/seller/Listing/create_listing_screen.dart';
import 'package:flutter/material.dart';
import 'package:feri_thrift/view/Dashboard/seller/seller_dashboard_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SellerAnalyticsScreen(),
    );
  }
}
