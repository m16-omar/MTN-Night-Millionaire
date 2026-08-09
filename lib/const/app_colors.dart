import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Backgrounds
  static const Color background = Color(0xFF000000); // Pure black
  static const Color backgroundDark = Color(0xFF0A0A0A);
  static const Color backgroundCard = Color(0xFF111111);
  static const Color cardBackground = Color(0xFF1A1A1A);
  static const Color cardBackgroundLight = Color(0xFF222222);
  static const Color cardBorder = Color(0xFF2A2A2A);
  static const Color divider = Color(0xFF262626);

  // Primary brand
  static const Color primary = Color(0xFF000000);
  static const Color primaryDark = Color(0xFF000000);

  // Gold Accent
  static const Color accentGold = Color(0xFFFFB800);
  static const Color accentGoldLight = Color(0xFFFFCC44);
  static const Color accentGoldDark = Color(0xFFD49900);
  static const Color accentGoldMuted = Color(0xFF3D2E00);

  // Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color successDark = Color(0xFF166534);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFF7F1D1D);
  static const Color live = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
  static const Color purple = Color(0xFF8B5CF6);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF4B5563);

  // Shimmer / Highlights
  static const Color shimmerBase = Color(0xFF1A1A1A);
  static const Color shimmerHighlight = Color(0xFF2A2A2A);

  // Gradients helpers
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFFFCC44), Color(0xFFFFB800), Color(0xFFD49900)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGoldGradient = LinearGradient(
    colors: [Color(0xFF1A1200), Color(0xFF0A0A0A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A1A1A), Color(0xFF111111)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
