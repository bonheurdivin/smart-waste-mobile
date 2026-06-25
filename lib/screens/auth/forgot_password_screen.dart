import 'package:flutter/material.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _otpSent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text(
          'Forgot Password',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),

              // Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Center(
                  child: Icon(
                    Icons.lock_outline,
                    size: 40,
                    color: Color(0xFF1B5E20),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                _otpSent ? 'Check Your Phone' : 'Reset Your Password',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _otpSent
                    ? 'Enter the code you received via phone or email'
                    : 'Enter your phone number and we\'ll send you a reset code',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 32),

              if (!_otpSent) ...[
                CustomInput(
                  label: 'Phone Number or Email',
                  placeholder: 'Enter phone or email',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                ),
                CustomButton(
                  text: 'Send Reset Code',
                  isLoading: _isLoading,
                  onPressed: () {
                    setState(() => _otpSent = true);
                  },
                ),
              ] else ...[
                CustomInput(
                  label: 'OTP Code',
                  placeholder: 'Enter 6-digit code',
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                ),
                CustomInput(
                  label: 'New Password',
                  placeholder: 'Enter new password',
                  controller: _newPasswordController,
                  isPassword: true,
                ),
                CustomButton(
                  text: 'Reset Password',
                  isLoading: _isLoading,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => setState(() => _otpSent = false),
                  child: const Text(
                    'Didn\'t receive a code? Resend',
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}