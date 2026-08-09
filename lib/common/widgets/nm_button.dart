import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../const/app_colors.dart';

/// Primary gold button used throughout the app.
class NMButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final bool isLoading;
  final bool isOutlined;

  const NMButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.backgroundColor = AppColors.accentGold,
    this.textColor = Colors.black,
    this.height = 52,
    this.isLoading = false,
    this.isOutlined = false,
  });

  const NMButton.outlined({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.backgroundColor = Colors.transparent,
    this.textColor = AppColors.textPrimary,
    this.height = 52,
    this.isLoading = false,
    this.isOutlined = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: isOutlined
              ? Border.all(color: AppColors.cardBorder, width: 1.5)
              : null,
          gradient: !isOutlined
              ? const LinearGradient(
                  colors: [Color(0xFFFFCC44), Color(0xFFFFB800)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          boxShadow: !isOutlined
              ? [
                  BoxShadow(
                    color: AppColors.accentGold.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: textColor,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      text,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isOutlined ? textColor : Colors.black,
                      ),
                    ),
                    if (icon != null) ...[
                      const SizedBox(width: 8),
                      Icon(icon, size: 20, color: isOutlined ? textColor : Colors.black),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
