import 'package:flutter/material.dart';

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

  final green = const Color(0xFF15583F);
  final grey = const Color(0xFF60717A);
  final background = const Color(0xFFFAFAF3);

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
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        toolbarHeight: 50,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: Text(
          '● FERI THRIFT',
          style: TextStyle(
            color: green,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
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
        Container(
          height: 105,
          width: 105,
          decoration: const BoxDecoration(
            color: Color(0xFFE7EADD),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.lock_reset,
            color: green,
            size: 50,
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Set New Password',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: Color(0xFF171717),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Your new password must be different\n'
              'from previously used passwords.',
          textAlign: TextAlign.center,
          style: TextStyle(color: grey, fontSize: 13, height: 1.6),
        ),
        const SizedBox(height: 30),
        _passwordField(
          controller: _newPasswordController,
          hint: 'Enter new password',
          obscure: _obscureNew,
          onToggle: () => setState(() => _obscureNew = !_obscureNew),
        ),
        const SizedBox(height: 16),
        _passwordField(
          controller: _confirmPasswordController,
          hint: 'Confirm new password',
          obscure: _obscureConfirm,
          onToggle: () =>
              setState(() => _obscureConfirm = !_obscureConfirm),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F1E9),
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
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: _resetPassword,
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Reset Password',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 15),
                Icon(Icons.arrow_forward, size: 25),
              ],
            ),
          ),
        ),
        const SizedBox(height: 35),
        Icon(Icons.verified_user_outlined, color: green, size: 95),
        const SizedBox(height: 12),
        Text(
          'ⓘ  After resetting, you can log in with\n'
              'your new password.',
          textAlign: TextAlign.center,
          style: TextStyle(color: grey, fontSize: 13, height: 1.5),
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
            color: green.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_circle_outline,
            color: green,
            size: 70,
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Password Reset!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: Color(0xFF171717),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Your password has been successfully\n'
              'updated. Please log in with your new\n'
              'password.',
          textAlign: TextAlign.center,
          style: TextStyle(color: grey, fontSize: 13, height: 1.6),
        ),
        const SizedBox(height: 45),
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: () {
              // Navigate back to Login screen (Make sure the route name matches your Login Screen)
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Back to Login',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 15),
                Icon(Icons.login, size: 22),
              ],
            ),
          ),
        ),
        const SizedBox(height: 35),
        Icon(Icons.verified_user_outlined, color: green, size: 95),
      ],
    );
  }

  Widget _passwordField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFFAAAAAA),
            fontSize: 12,
          ),
          prefixIcon: Icon(
            Icons.lock_outline,
            color: green,
            size: 21,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: grey,
              size: 20,
            ),
            onPressed: onToggle,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 22),
        ),
      ),
    );
  }

  Widget _rule(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(Icons.check_circle_outline, color: green, size: 16),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(color: grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}