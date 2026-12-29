import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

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
  bool isEmail = true;

  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final UserViewModel _viewModel = UserViewModel();

  String completePhoneNumber = '';

  @override
  void dispose() {
    emailController.dispose();
    phoneController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> sendReset() async {
    if (isEmail) {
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
    } else {
      if (phoneController.text.trim().isEmpty || completePhoneNumber.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter your phone number'),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reset code requested for $completePhoneNumber (Sandbox)'),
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
                'or phone number to receive a reset link/code.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                height: 52,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _tab('Email', Icons.mail_outline, true),
                    _tab('Phone Number', Icons.phone_outlined, false),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SizeTransition(
                      sizeFactor: animation,
                      alignment: Alignment.topCenter,
                      child: child,
                    ),
                  );
                },
                child: isEmail ? _emailInput() : _phoneInput(),
              ),
              const SizedBox(height: 30),
              _viewModel.isLoading
                  ? const CircularProgressIndicator(color: AppColors.primaryGreen)
                  : CustomButton(
                      text: isEmail ? 'Send Reset Link' : 'Send Reset Code',
                      onPressed: sendReset,
                      icon: Icons.arrow_forward,
                    ),
              const SizedBox(height: 35),
              SecurityInfoCard(
                text: isEmail
                    ? 'ⓘ  You’ll receive a reset link in your email\nshortly.'
                    : 'ⓘ  You’ll receive a verification code on your\nphone shortly.',
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(String title, IconData icon, bool email) {
    final selected = isEmail == email;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(40),
        child: InkWell(
          borderRadius: BorderRadius.circular(40),
          onTap: () {
            setState(() {
              isEmail = email;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? AppColors.primaryGreen : Colors.transparent,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: selected ? Colors.white : AppColors.primaryGreen,
                  size: 18,
                ),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.grey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _emailInput() {
    return CustomTextField(
      fieldKey: const ValueKey('email'),
      controller: emailController,
      hintText: 'Enter your email address',
      prefixIcon: Icons.mail_outline,
      keyboardType: TextInputType.emailAddress,
    );
  }

  Widget _phoneInput() {
    return Container(
      key: const ValueKey('phone'),
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: IntlPhoneField(
        controller: phoneController,
        initialCountryCode: 'NP',
        showDropdownIcon: true,
        dropdownIconPosition: IconPosition.trailing,
        flagsButtonPadding: const EdgeInsets.symmetric(horizontal: 5),
        disableLengthCheck: true,
        style: const TextStyle(fontSize: 13),
        dropdownTextStyle: const TextStyle(
          color: AppColors.primaryGreen,
          fontSize: 13,
        ),
        decoration: const InputDecoration(
          hintText: 'Enter your phone number',
          hintStyle: TextStyle(
            color: AppColors.hintGrey,
            fontSize: 12,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 18),
        ),
        onChanged: (phone) {
          completePhoneNumber = phone.completeNumber;
        },
      ),
    );
  }
}
