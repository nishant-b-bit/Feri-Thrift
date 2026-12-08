import 'package:flutter/material.dart';
import 'view/authentication/signup_page.dart';
import 'package:feri_thrift/view/Dashboard/ban_abusive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupScreen(),
    );
  }
}