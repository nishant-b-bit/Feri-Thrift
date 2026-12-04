// import 'package:flutter/material.dart';
// import 'view/Dashboard/buyer/buyer_escrow_screen.dart';
//
// import 'view/authentication/login_page.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: LoginScreen(),
//     );
//   }
// }
//
//

import 'package:flutter/material.dart';
import 'view/Dashboard//buyer/ai_recommendation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AiRecommendationScreen(),
    );
  }
}
