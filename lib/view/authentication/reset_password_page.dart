import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/logo_header.dart';
import '../../widgets/security_info_card.dart';

class ResetPasswordPage extends StatefulWidget {
  final String emailOrPhone;
  final bool isEmail;

  const ResetPasswordPage({
    super.key,
    required this.emailOrPhone,
    required this.isEmail,
  });

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSuccess = false;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validatePassword() {
    final pass = _newPasswordController.text;
    if (pass.isEmpty) return 'Password cannot be empty';
    if (pass.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(pass)) {
      return 'Add at least one uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(pass)) {
      return 'Add at least one number';
    }
    return null;
  }

  void _resetPassword() {
    final err = _validatePassword();
    if (err != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(err)));
      return;
    }
    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    setState(() => _isSuccess = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const FeriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _isSuccess ? _buildSuccess() : _buildForm(),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        const SizedBox(height: 20),
        const AppLogoHeader(
          centerIcon: Icons.lock_reset,
        ),
        const SizedBox(height: 25),
        const Text(
          'Set New Password',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Your new password must be different\n'
          'from previously used passwords.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.grey, fontSize: 13, height: 1.6),
        ),
        const SizedBox(height: 30),
        CustomTextField(
          controller: _newPasswordController,
          hintText: 'Enter new password',
          prefixIcon: Icons.lock_outline,
          obscureText: _obscureNew,
          suffixIcon: IconButton(
            icon: Icon(
              _obscureNew
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: AppColors.grey,
              size: 20,
            ),
            onPressed: () => setState(() => _obscureNew = !_obscureNew),
          ),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: _confirmPasswordController,
          hintText: 'Confirm new password',
          prefixIcon: Icons.lock_outline,
          obscureText: _obscureConfirm,
          suffixIcon: IconButton(
            icon: Icon(
              _obscureConfirm
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: AppColors.grey,
              size: 20,
            ),
            onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _rule('At least 8 characters'),
              _rule('Contains an uppercase letter'),
              _rule('Contains a number'),
            ],
          ),
        ),
        const SizedBox(height: 28),
        CustomButton(
          text: 'Reset Password',
          onPressed: _resetPassword,
          icon: Icons.arrow_forward,
        ),
        const SizedBox(height: 35),
        const SecurityInfoCard(
          text: 'ⓘ  After resetting, you can log in with\n'
              'your new password.',
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  Widget _buildSuccess() {
    return Column(
      children: [
        const SizedBox(height: 60),
        Container(
          height: 120,
          width: 120,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle_outline,
            color: AppColors.primaryGreen,
            size: 70,
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Password Reset!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Your password has been successfully\n'
          'updated. Please log in with your new\n'
          'password.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.grey, fontSize: 13, height: 1.6),
        ),
        const SizedBox(height: 45),
        CustomButton(
          text: 'Back to Login',
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          icon: Icons.login,
        ),
        const SizedBox(height: 35),
        const SecurityInfoCard(text: ''),
      ],
    );
  }

  Widget _rule(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: AppColors.primaryGreen, size: 16),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(color: AppColors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
