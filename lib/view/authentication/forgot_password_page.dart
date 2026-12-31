import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../viewmodel/user_view_model.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/logo_header.dart';
import '../../widgets/security_info_card.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final UserViewModel _viewModel = UserViewModel();

  @override
  void dispose() {
    emailController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> sendReset() async {
    final email = emailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
        ),
      );
      return;
    }

    final success = await _viewModel.sendPasswordResetEmail(email);
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset email sent! Check your inbox.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_viewModel.errorMessage ?? 'Failed to send reset email'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FeriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 12),
              const AppLogoHeader(),
              const SizedBox(height: 22),
              const Text(
                'Reset Password',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Enter your registered email address\n'
                'to receive a password reset link.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              CustomTextField(
                fieldKey: const ValueKey('email'),
                controller: emailController,
                hintText: 'Enter your email address',
                prefixIcon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 30),
              _viewModel.isLoading
                  ? const CircularProgressIndicator(color: AppColors.primaryGreen)
                  : CustomButton(
                      text: 'Send Reset Link',
                      onPressed: sendReset,
                      icon: Icons.arrow_forward,
                    ),
              const SizedBox(height: 35),
              const SecurityInfoCard(
                text: 'ⓘ  You’ll receive a reset link in your email\nshortly.',
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
