import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../const/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _spinnerController;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _spinnerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _logoScale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: const Interval(0.0, 0.5)),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _logoController.forward().then((_) => _textController.forward());

    Future.delayed(const Duration(milliseconds: 2800), () {
      if (mounted) context.go('/onboarding1');
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _spinnerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Pyramid background glow effect
          Positioned.fill(
            child: CustomPaint(painter: _PyramidBackgroundPainter()),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),
                // Logo
                ScaleTransition(
                  scale: _logoScale,
                  child: FadeTransition(
                    opacity: _logoOpacity,
                    child: const _NLogoWidget(),
                  ),
                ),
                const SizedBox(height: 32),
                // Title text
                FadeTransition(
                  opacity: _textOpacity,
                  child: SlideTransition(
                    position: _textSlide,
                    child: Column(
                      children: [
                        Text(
                          'NIGHT',
                          style: TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textPrimary,
                            letterSpacing: 6,
                            shadows: [
                              Shadow(
                                color: Colors.white.withValues(alpha: 0.3),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                        ShaderMask(
                          shaderCallback: (bounds) =>
                              AppColors.goldGradient.createShader(bounds),
                          child: const Text(
                            'MILLIONAIRE',
                            style: TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 32,
                              height: 1.5,
                              color: AppColors.accentGold,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'PLAY. LEARN. WIN BIG.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.accentGold,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 32,
                              height: 1.5,
                              color: AppColors.accentGold,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                // Gold spinner
                FadeTransition(
                  opacity: _textOpacity,
                  child: AnimatedBuilder(
                    animation: _spinnerController,
                    builder: (context, child) {
                      return CustomPaint(
                        size: const Size(36, 36),
                        painter: _GoldSpinnerPainter(
                          progress: _spinnerController.value,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                FadeTransition(
                  opacity: _textOpacity,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Your knowledge. Your night. ',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        TextSpan(
                          text: 'Your glory.',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accentGold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NLogoWidget extends StatelessWidget {
  const _NLogoWidget();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        // Glow ring
        Container(
          width: 170,
          height: 170,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accentGold.withValues(alpha: 0.4),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
        ),
        // Outer gold ring
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFFB8860B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Inner dark circle
        Positioned(
          top: 5,
          left: 5,
          child: Container(
            width: 150,
            height: 150,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF0D0D0D),
            ),
          ),
        ),
        // "N" letter
        const Positioned(
          top: 20,
          child: Text(
            'N',
            style: TextStyle(
              fontSize: 96,
              fontWeight: FontWeight.w900,
              color: AppColors.accentGold,
              height: 1.1,
            ),
          ),
        ),
        // Crown on top
        Positioned(
          top: -16,
          child: Icon(
            Icons.emoji_events_rounded,
            color: AppColors.accentGold,
            size: 36,
          ),
        ),
      ],
    );
  }
}

class _PyramidBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 0.8,
        colors: [
          AppColors.accentGold.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw subtle pyramid shapes
    final pyramidPaint = Paint()
      ..color = const Color(0xFF1A1200).withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    // Left pyramid
    final leftPyramid = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width * 0.25, size.height * 0.2)
      ..lineTo(size.width * 0.5, size.height)
      ..close();
    canvas.drawPath(leftPyramid, pyramidPaint);

    // Right pyramid
    final rightPyramid = Path()
      ..moveTo(size.width * 0.5, size.height)
      ..lineTo(size.width * 0.75, size.height * 0.3)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(rightPyramid, pyramidPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GoldSpinnerPainter extends CustomPainter {
  final double progress;
  _GoldSpinnerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.accentGold
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final trackPaint = Paint()
      ..color = AppColors.accentGold.withValues(alpha: 0.2)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 2;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + (progress * 2 * math.pi),
      math.pi * 0.8,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_GoldSpinnerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
