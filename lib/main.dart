import 'package:flutter/material.dart';
import 'package:feri_thrift/view/dashboard/seller/seller_dashboard_screen.dart';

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
      home: SellerDashboardScreen(),
    );
  }
}
