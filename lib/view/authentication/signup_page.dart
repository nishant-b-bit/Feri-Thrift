import 'package:flutter/material.dart';
import 'package:feri_thrift/constants/colors.dart';
<<<<<<< Updated upstream
=======
import 'package:feri_thrift/view/authentication/login_page.dart';
import 'package:feri_thrift/view/home/home_page.dart';
import 'package:feri_thrift/view/dashboard/seller/seller_dashboard_screen.dart';
import '../../viewmodel/user_view_model.dart';
>>>>>>> Stashed changes

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool explorerSelected = true;
  bool showPassword = false;
  bool agreed = false;

  @override
<<<<<<< Updated upstream
=======
  void dispose() {
    _fullNameController.dispose();
    _mobileNumberController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _userViewModel.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    final fullName = _fullNameController.text.trim();
    final mobileNumber = _mobileNumberController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (fullName.isEmpty || mobileNumber.isEmpty || email.isEmpty || password.isEmpty) {
      _showSnackBar('Please fill in all input fields.');
      return;
    }

    if (password.length < 6) {
      _showSnackBar('Password must be at least 6 characters.');
      return;
    }

    final accountType = explorerSelected ? 'Thrift Explorer' : 'Wardrobe Seller';

    final success = await _userViewModel.signUp(
      fullName: fullName,
      mobileNumber: mobileNumber,
      email: email,
      password: password,
      accountType: accountType,
    );

    if (!mounted) return;

    if (success) {
      _showSnackBar('Account created successfully!');
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => explorerSelected
              ? const HomePage()
              : const SellerDashboardScreen(),
        ),
        (route) => false,
      );
    } else {
      _showSnackBar(_userViewModel.errorMessage ?? 'Failed to create account.');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
>>>>>>> Stashed changes
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,

      appBar: AppBar(
        backgroundColor: AppColors.offWhite,
        elevation: 0,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          "● FERITHRIFT",
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),

            CircleAvatar(
              radius: 43,
              backgroundColor: AppColors.softGreenBg,
              child: ClipOval(
                child: Image.asset(
                  'assets/image/img.png',
                  width: 86,
                  height: 86,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Create Your Account",
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Buy, sell, and re-wear authentic vintage & "
                  "pre-loved fashion across Nepal.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.lightSage,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          explorerSelected = true;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: explorerSelected
                            ? AppColors.primaryMedium
                            : AppColors.lightSage,
                        foregroundColor: explorerSelected
                            ? Colors.white
                            : Colors.black,
                        elevation: 0,
                      ),
                      child: const Text("Thrift Explorer"),
                    ),
                  ),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          explorerSelected = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !explorerSelected
                            ? AppColors.primaryMedium
                            : AppColors.lightSage,
                        foregroundColor: !explorerSelected
                            ? Colors.white
                            : Colors.black,
                        elevation: 0,
                      ),
                      child: const Text("Wardrobe Seller"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Full Name"),
            ),

            const SizedBox(height: 8),

            TextField(
              decoration: InputDecoration(
                hintText: "e.g. Salina Shakya",
                prefixIcon: const Icon(Icons.person_outline),
                filled: true,
                fillColor: AppColors.cardLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Mobile Number"),
            ),

            const SizedBox(height: 8),

            TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "+977 98XXXXXXXX",
                prefixIcon: const Icon(Icons.phone_android),
                filled: true,
                fillColor: AppColors.cardLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Email Address"),
            ),

            const SizedBox(height: 8),

            TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: "example@gmail.com",
                prefixIcon: const Icon(Icons.email_outlined),
                filled: true,
                fillColor: AppColors.cardLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Create Password"),
            ),

            const SizedBox(height: 8),

            TextField(
              obscureText: !showPassword,
              decoration: InputDecoration(
                hintText: "Minimum 8 characters",
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      showPassword = !showPassword;
                    });
                  },
                  icon: Icon(
                    showPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                filled: true,
                fillColor: AppColors.cardLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: agreed,
                  activeColor: AppColors.primaryDark,
                  onChanged: (value) {
                    setState(() {
                      agreed = value!;
                    });
                  },
                ),

                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      "I agree to Feri Thrift Terms of Service, "
                          "Community Thrift Guidelines & Privacy Policy.",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ),
<<<<<<< Updated upstream
=======
                const SizedBox(height: 25),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text("OR SIGN UP WITH"),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cardLight,
                      foregroundColor: Colors.black,
                      elevation: 0,
                    ),
                    child: const Text("G  Google"),
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
>>>>>>> Stashed changes
              ],
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: agreed ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryMedium,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Create Account & Continue →",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Text("OR SIGN UP WITH"),
                ),
                Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cardLight,
                  foregroundColor: Colors.black,
                  elevation: 0,
                ),
                child: const Text("G  Google"),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account? "),

                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Sign In",
                    style: TextStyle(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
