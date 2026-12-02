
import 'package:feri_thrift/view/Dashboard/admin/admin_dashbaord_screen.dart';
import 'package:feri_thrift/view/Dashboard/seller/seller_dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'view/authentication/signup_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: AdminDashboardScreen(),
    );
  }
}
