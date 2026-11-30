import 'package:flutter/material.dart';
import 'package:feri_thrift/view/Dashboard/ban_abusive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdminUserDetailsScreen(
        user: {
          "name": "Pemba Sherpa",
          "username": "@pemba_ktm",
          "role": "Buyer & Seller",
          "status": "Active",
          "banReason": "",
        },
        onUserUpdated: () {},
      ),
    );
  }
}