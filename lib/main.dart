// import 'package:flutter/material.dart';
// import 'view/Dashboard//buyer/buyer_escrow_screen.dart';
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
//       home: BuyerEscrowScreen(),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'view/Dashboard//buyer/ai_recommendation_screen.dart';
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
//       home: AiRecommendationScreen(),
//     );
//   }
// }

import 'package:feri_thrift/view/Dashboard/buyer/Payment_scrren.dart';
import 'package:flutter/material.dart';
import 'package:feri_thrift/view/Dashboard/buyer/confirm_receipt_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PaymentSuccessScreen(
        orderId: 'ORD-001',
        itemName: 'Vintage Denim Jacket',
        sellerName: 'Anita Shrestha',
        amount: 1500,
      ),
    );
  }
}