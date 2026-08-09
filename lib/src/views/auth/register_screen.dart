import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../common/widgets/auth_widgets.dart';
import '../../../const/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _referralController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _referralController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned(
            top: -80,
            left: 0,
            right: 0,
            child: Container(
              height: 240,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.accentGold.withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                  radius: 0.7,
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  // Back button
                  GestureDetector(
                    onTap: () => context.go('/login'),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Join Night Millionaire and start winning!',
                    style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  _Label('Full Name'),
                  NMTextField(controller: _nameController, hint: 'Enter your full name', prefixIcon: Icons.person_outline_rounded),
                  const SizedBox(height: 14),
                  _Label('Phone Number'),
                  NMTextField(controller: _phoneController, hint: 'Enter your phone number', keyboardType: TextInputType.phone, prefixIcon: Icons.phone_outlined),
                  const SizedBox(height: 14),
                  _Label('Password'),
                  NMTextField(
                    controller: _passwordController,
                    hint: 'Create a strong password',
                    obscureText: _obscurePassword,
                    prefixIcon: Icons.lock_outline_rounded,
                    suffix: GestureDetector(
                      onTap: () => setState(() => _obscurePassword = !_obscurePassword),
                      child: Icon(
                        _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.textMuted,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _Label('Referral Code (Optional)'),
                  NMTextField(controller: _referralController, hint: 'Enter referral code', prefixIcon: Icons.card_giftcard_rounded),
                  const SizedBox(height: 16),
                  // Terms checkbox
                  GestureDetector(
                    onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          margin: const EdgeInsets.only(top: 1),
                          decoration: BoxDecoration(
                            color: _agreeToTerms ? AppColors.accentGold : AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(color: _agreeToTerms ? AppColors.accentGold : AppColors.cardBorder, width: 1.5),
                          ),
                          child: _agreeToTerms
                              ? const Icon(Icons.check_rounded, color: Colors.black, size: 14)
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(text: 'I agree to the ', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                TextSpan(text: 'Terms of Service', style: TextStyle(color: AppColors.accentGold, fontWeight: FontWeight.w600, fontSize: 13)),
                                TextSpan(text: ' and ', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.accentGold, fontWeight: FontWeight.w600, fontSize: 13)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  NMGoldButton(
                    text: 'CREATE ACCOUNT',
                    onTap: () => context.go('/otp'),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account? ', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                      GestureDetector(
                        onTap: () => context.go('/login'),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(color: AppColors.accentGold, fontWeight: FontWeight.w700, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
    );
  }
}
