import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../viewmodel/user_view_model.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/logo_header.dart';
import '../../widgets/security_info_card.dart';
import 'login_page.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final UserViewModel _viewModel = UserViewModel();

  bool _isLoading = false;
  bool _emailSent = false;
  String _sentEmail = '';

  @override
  void dispose() {
    emailController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _navigateToLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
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

    setState(() => _isLoading = true);

    final success = await _viewModel.sendPasswordResetEmail(email);
    if (!mounted) return;

    setState(() => _isLoading = false);

    if (success) {
      setState(() {
        _emailSent = true;
        _sentEmail = email;
      });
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
      appBar: FeriAppBar(
        onBackPressed: _navigateToLogin,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: _emailSent ? _buildSuccessState() : _buildFormState(),
        ),
      ),
    );
  }

  Widget _buildFormState() {
    return Column(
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
        CustomButton(
          text: 'Send Reset Link',
          isLoading: _isLoading,
          onPressed: sendReset,
          icon: Icons.arrow_forward,
        ),
        const SizedBox(height: 35),
        const SecurityInfoCard(
          text: 'ⓘ  You’ll receive a reset link in your email\nshortly.',
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  Widget _buildSuccessState() {
    return Column(
      children: [
        const SizedBox(height: 40),
        Container(
          height: 110,
          width: 110,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withAlpha(25),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.mark_email_read_outlined,
            color: AppColors.primaryGreen,
            size: 65,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Check Your Email',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'We have sent a password reset link to:\n$_sentEmail\n\nPlease check your inbox and follow the instructions to reset your password.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 13,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 36),
        CustomButton(
          text: 'Back to Login',
          onPressed: _navigateToLogin,
          icon: Icons.arrow_back,
          isIconTrailing: false,
        ),
        const SizedBox(height: 35),
        const SecurityInfoCard(
          text: 'ⓘ  If you don\'t see the email, please check your spam folder.',
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
