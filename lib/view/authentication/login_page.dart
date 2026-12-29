import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:feri_thrift/constants/colors.dart';
import 'package:feri_thrift/constants/app_image.dart';
import 'package:feri_thrift/widgets/app_button.dart';
import 'package:feri_thrift/viewmodel/user_view_model.dart';
import 'package:feri_thrift/view/authentication/signup_page.dart';
import 'package:feri_thrift/view/home/home_page.dart';
import 'package:feri_thrift/view/dashboard/seller/seller_dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  final UserViewModel? viewModel;

  const LoginScreen({super.key, this.viewModel});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _useMobile = true;
  bool _usePassword = false;

  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  late final UserViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.viewModel ?? UserViewModel();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLoginSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_usePassword) {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      final success = await _viewModel.loginWithEmailPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;
      if (success) {
        _navigateToDashboard('Welcome back!');
      } else if (_viewModel.errorMessage != null) {
        _showErrorSnackBar(_viewModel.errorMessage!);
      }
    } else {
      final destination = _useMobile
          ? _phoneController.text.trim()
          : _emailController.text.trim();

      final success = await _viewModel.sendOtp(destination: destination);

      if (!mounted) return;
      if (success) {
        _showOtpModal(destination);
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    final success = await _viewModel.signInWithGoogle();
    if (!mounted) return;
    if (success) {
      _navigateToDashboard('Logged in with Google.');
    } else if (_viewModel.errorMessage != null) {
      _showErrorSnackBar(_viewModel.errorMessage!);
    }
  }

  void _showOtpModal(String destination) {
    final otpController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bottomSheetContext) {
        return ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.chip,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Enter 6-Digit Verification Code',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _useMobile
                        ? 'Code sent to +977 $destination'
                        : 'Code sent to $destination',
                    style: const TextStyle(fontSize: 13, color: AppColors.muted),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    autofocus: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    style: const TextStyle(
                      fontSize: 24,
                      letterSpacing: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                    decoration: InputDecoration(
                      hintText: '••••••',
                      hintStyle: const TextStyle(
                        letterSpacing: 6,
                        color: AppColors.chip,
                      ),
                      filled: true,
                      fillColor: AppColors.field,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  AppPrimaryButton(
                    label: 'Verify & Sign In',
                    isLoading: _viewModel.isLoading,
                    onPressed: () async {
                      if (otpController.text.length != 6) {
                        _showErrorSnackBar('Please enter all 6 digits.');
                        return;
                      }

                      final navigator = Navigator.of(context);
                      final success = await _viewModel.verifyOtp(
                        mobileNumber: destination,
                        otpCode: otpController.text.trim(),
                      );

                      if (!mounted) return;
                      navigator.pop();

                      if (success) {
                        _navigateToDashboard('Authentication successful!');
                      } else if (_viewModel.errorMessage != null) {
                        _showErrorSnackBar(_viewModel.errorMessage!);
                      }
                    },
                    height: 52,
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(bottomSheetContext);
                        _handleLoginSubmit();
                      },
                      child: const Text(
                        'Resend Code',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _navigateToDashboard(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary,
      ),
    );

    final isSeller = _viewModel.currentUser?.accountType == 'Wardrobe Seller';

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => isSeller
            ? const SellerDashboardScreen()
            : const HomePage(),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.primary),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildLogo(),
                    const SizedBox(height: 14),
                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Sign in to discover curated vintage & pre-loved treasures in Nepal.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.muted,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildToggle(),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _useMobile ? 'Mobile Number' : 'Email Address',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _useMobile ? _buildPhoneField() : _buildEmailField(),
                    if (_usePassword) ...[
                      const SizedBox(height: 14),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildPasswordField(),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _usePassword
                              ? 'Login with Password'
                              : 'Fast login with SMS OTP',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.muted,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() => _usePassword = !_usePassword);
                          },
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            _usePassword
                                ? 'Use OTP Code instead'
                                : 'Use Password instead',
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    AppPrimaryButton(
                      label: _usePassword
                          ? 'Sign In'
                          : (_useMobile ? 'Send OTP Code' : 'Send Login Code'),
                      icon: Icons.login,
                      isLoading: _viewModel.isLoading,
                      onPressed: _handleLoginSubmit,
                      height: 52,
                    ),
                    const SizedBox(height: 24),
                    _buildDivider(),
                    const SizedBox(height: 18),
                    AppOutlinedButton(
                      label: 'Continue with Google',
                      icon: Icons.g_mobiledata,
                      onPressed: _viewModel.isLoading ? null : _handleGoogleSignIn,
                      height: 48,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                          style: TextStyle(color: AppColors.muted),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogo() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(
        AppImage.logo,
        width: 220,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.checkroom,
            size: 60,
            color: AppColors.primary,
          );
        },
      ),
    );
  }

  Widget _buildToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _toggleItem('Mobile Number', Icons.smartphone_outlined, true),
          _toggleItem('Email', Icons.mail_outline, false),
        ],
      ),
    );
  }

  Widget _toggleItem(String label, IconData icon, bool mobile) {
    final selected = _useMobile == mobile;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _useMobile = mobile),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AppColors.card : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Text('🇳🇵', style: TextStyle(fontSize: 18)),
          const SizedBox(width: 6),
          const Text(
            '+977',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(width: 10),
          Container(width: 1, height: 20, color: AppColors.muted),
          const SizedBox(width: 10),
          Expanded(
            child: TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              style: const TextStyle(fontSize: 16),
              decoration: const InputDecoration(
                hintText: '9841234567',
                border: InputBorder.none,
                errorStyle: TextStyle(height: 0.8),
              ),
              validator: (v) {
                if (v == null || v.length != 10 || !v.startsWith('9')) {
                  return 'Enter a valid 10-digit number';
                }
                return null;
              },
            ),
          ),
          const Icon(
            Icons.verified_user_outlined,
            size: 20,
            color: AppColors.muted,
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          hintText: 'you@example.com',
          prefixIcon: Icon(Icons.mail_outline, color: AppColors.muted),
          border: InputBorder.none,
        ),
        validator: (v) {
          final ok = RegExp(
            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
          ).hasMatch(v?.trim() ?? '');
          return ok ? null : 'Enter a valid email address';
        },
      ),
    );
  }

  Widget _buildPasswordField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
        controller: _passwordController,
        obscureText: true,
        decoration: const InputDecoration(
          hintText: '••••••••',
          prefixIcon: Icon(Icons.lock_outline, color: AppColors.muted),
          border: InputBorder.none,
        ),
        validator: (v) {
          if (v == null || v.length < 6) {
            return 'Password must be at least 6 characters';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: const [
        Expanded(child: Divider(color: AppColors.chip)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              fontSize: 11.5,
              letterSpacing: 1,
              color: AppColors.muted,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.chip)),
      ],
    );
  }
}
