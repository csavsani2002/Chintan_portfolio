import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color sky = Color(0xFF38BDF8);
  static const Color pageBg = Color(0xFFF8FAFC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkText = Color(0xFF0F172A);
  static const Color greyText = Color(0xFF64748B);
  static const Color mutedText = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);
  static const Color badgeBg = Color(0xFFDBEAFE);
  static const Color greenBadgeBg = Color(0xFFDCFCE7);
  static const Color greenBadgeText = Color(0xFF16A34A);
  static const Color footerBg = Color(0xFF0F172A);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, sky],
  );

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}
