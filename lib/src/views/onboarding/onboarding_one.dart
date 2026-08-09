import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';
import '../../../common/widgets/nm_button.dart';

class OnboardingOneScreen extends StatelessWidget {
  const OnboardingOneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingShell(
      pageIndex: 0,
      illustration: _OnboardingIllustration1(),
      title: 'Welcome to',
      titleHighlight: 'Night Millionaire',
      subtitle: 'The ultimate game show experience\nwhere knowledge meets rewards.',
      buttonText: 'Next',
      nextRoute: '/onboarding2',
    );
  }
}

class OnboardingTwoScreen extends StatelessWidget {
  const OnboardingTwoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingShell(
      pageIndex: 1,
      illustration: _OnboardingIllustration2(),
      title: 'Play Exciting',
      titleHighlight: 'Quiz Games',
      subtitle: 'Answer questions, test your knowledge\nand climb your way to the top.',
      buttonText: 'Next',
      nextRoute: '/onboarding3',
    );
  }
}

class OnboardingThreeScreen extends StatelessWidget {
  const OnboardingThreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingShell(
      pageIndex: 2,
      illustration: _OnboardingIllustration3(),
      title: 'Win Big,',
      titleHighlight: 'Earn Rewards',
      subtitle: 'Earn points, unlock amazing prizes\nand turn your knowledge into real rewards.',
      buttonText: 'Get Started',
      nextRoute: '/login',
    );
  }
}

class _OnboardingShell extends StatelessWidget {
  final int pageIndex;
  final Widget illustration;
  final String title;
  final String titleHighlight;
  final String subtitle;
  final String buttonText;
  final String nextRoute;

  const _OnboardingShell({
    required this.pageIndex,
    required this.illustration,
    required this.title,
    required this.titleHighlight,
    required this.subtitle,
    required this.buttonText,
    required this.nextRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background glow
          Positioned(
            top: -60,
            left: 0,
            right: 0,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    AppColors.accentGold.withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                  radius: 0.8,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Skip button
                Padding(
                  padding: const EdgeInsets.only(right: 20, top: 8),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => context.go('/login'),
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                // Illustration
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: illustration,
                  ),
                ),
                // Text content
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          titleHighlight,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: AppColors.accentGold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                // Page dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    final isActive = i == pageIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.accentGold
                            : AppColors.cardBorder,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                // Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: NMButton(
                    text: buttonText,
                    onPressed: () => context.go(nextRoute),
                    icon: Icons.arrow_forward_rounded,
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Onboarding Illustrations ────────────────────────────────────────────────

class _OnboardingIllustration1 extends StatelessWidget {
  const _OnboardingIllustration1();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGold.withValues(alpha: 0.3),
                  blurRadius: 60,
                  spreadRadius: 20,
                ),
              ],
            ),
          ),
          // Platform base
          Positioned(
            bottom: 20,
            child: Container(
              width: 180,
              height: 24,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.accentGold.withValues(alpha: 0.5),
                    AppColors.accentGoldDark.withValues(alpha: 0.3),
                  ],
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          // Gold ring
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFF8B6914)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Inner dark
          Container(
            width: 188,
            height: 188,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF0D0D0D),
            ),
          ),
          // N letter
          const Text(
            'N',
            style: TextStyle(
              fontSize: 120,
              fontWeight: FontWeight.w900,
              color: AppColors.accentGold,
              height: 1.1,
            ),
          ),
          // Crown top
          const Positioned(
            top: 10,
            child: Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 44),
          ),
          // Floating diamond sparkles
          Positioned(top: 30, right: 30, child: _Sparkle(size: 12)),
          Positioned(top: 60, left: 20, child: _Sparkle(size: 8)),
          Positioned(bottom: 60, right: 20, child: _Sparkle(size: 10)),
        ],
      ),
    );
  }
}

class _OnboardingIllustration2 extends StatelessWidget {
  const _OnboardingIllustration2();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Phone mockup
          Container(
            width: 200,
            height: 280,
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.accentGold, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGold.withValues(alpha: 0.2),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: const Text(
                    'Question 5',
                    style: TextStyle(
                      color: AppColors.accentGold,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Which planet is known as the Red Planet?',
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 12),
                _QuizOption(label: 'Mercury', isSelected: false),
                _QuizOption(label: 'Mars', isSelected: true),
                _QuizOption(label: 'Jupiter', isSelected: false),
                _QuizOption(label: 'Venus', isSelected: false),
              ],
            ),
          ),
          // Trophy on left
          Positioned(
            left: 0,
            bottom: 60,
            child: _FloatingWidget(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.accentGoldMuted,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.emoji_events_rounded, color: AppColors.accentGold, size: 32),
              ),
            ),
          ),
          // Coin on right
          Positioned(
            right: 0,
            top: 60,
            child: _FloatingWidget(
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accentGold,
                ),
                child: const Icon(Icons.star_rounded, color: Colors.black, size: 24),
              ),
            ),
          ),
          Positioned(top: 20, right: 30, child: _Sparkle(size: 10)),
          Positioned(bottom: 30, left: 30, child: _Sparkle(size: 8)),
        ],
      ),
    );
  }
}

class _OnboardingIllustration3 extends StatelessWidget {
  const _OnboardingIllustration3();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentGold.withValues(alpha: 0.2),
                  blurRadius: 60,
                  spreadRadius: 20,
                ),
              ],
            ),
          ),
          // Gift box
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Bow
              Container(
                width: 60,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.accentGold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.card_giftcard_rounded, color: Colors.black, size: 20),
              ),
              // Box
              Container(
                width: 160,
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.accentGold, width: 2),
                ),
                child: Center(
                  child: Icon(
                    Icons.redeem_rounded,
                    color: AppColors.accentGold.withValues(alpha: 0.3),
                    size: 64,
                  ),
                ),
              ),
            ],
          ),
          // Coin
          Positioned(
            right: 20,
            bottom: 50,
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentGold,
              ),
              child: const Icon(Icons.star_rounded, color: Colors.black, size: 28),
            ),
          ),
          // Small gift card
          Positioned(
            left: 10,
            bottom: 60,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentGold),
              ),
              child: const Icon(Icons.card_giftcard_rounded, color: AppColors.accentGold, size: 24),
            ),
          ),
          Positioned(top: 20, right: 40, child: _Sparkle(size: 10)),
          Positioned(top: 50, left: 30, child: _Sparkle(size: 8)),
          Positioned(bottom: 20, right: 50, child: _Sparkle(size: 6)),
        ],
      ),
    );
  }
}

class _QuizOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _QuizOption({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.success : const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textSecondary,
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _Sparkle extends StatelessWidget {
  final double size;
  const _Sparkle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.diamond_rounded, color: AppColors.accentGold, size: size);
  }
}

class _FloatingWidget extends StatelessWidget {
  final Widget child;
  const _FloatingWidget({required this.child});

  @override
  Widget build(BuildContext context) => child;
}
