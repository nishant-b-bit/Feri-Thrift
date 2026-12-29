import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lottie/lottie.dart';

import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/widgets/logo_header.dart';
import 'package:feri_thrift/repository/user_repo_impl.dart';
import 'package:feri_thrift/view/authentication/signup_page.dart';
import 'package:feri_thrift/view/home/home_page.dart';
import 'package:feri_thrift/view/dashboard/seller/seller_dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  void _checkAuthAndNavigate() {
    _timer = Timer(const Duration(seconds: 3), () async {
      if (!mounted) return;

      final firebaseUser = FirebaseAuth.instance.currentUser;

      Widget targetScreen = const SignupScreen();

      if (firebaseUser != null) {
        try {
          final userDoc = await UserRepoImpl().getUserData(firebaseUser.uid);
          if (userDoc?.accountType == 'Wardrobe Seller') {
            targetScreen = const SellerDashboardScreen();
          } else {
            targetScreen = const HomePage();
          }
        } catch (_) {
          targetScreen = const HomePage();
        }
      }

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => targetScreen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox.expand(
        child: Lottie.asset(
          'assets/animation/ftsplash.json',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: AppLogoHeader(size: 150),
            );
          },
        ),
      ),
    );
  }
}
