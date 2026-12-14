import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'constants/colors.dart';
import 'view/dashboard/admin/admin_dashbaord_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
=======
import 'package:feri_thrift/view/Dashboard/seller/seller_dashboard_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
>>>>>>> origin/rojan-lamichhane
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Feri Thrift',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryGreen,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const AdminDashboardScreen(),
=======
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SellerDashboardScreen(),
>>>>>>> origin/rojan-lamichhane
    );
  }
}
