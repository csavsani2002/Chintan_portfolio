import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class SectionEyebrow extends StatelessWidget {
  final String label;

  const SectionEyebrow(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.badgeBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String darkPart;
  final String bluePart;

  const SectionHeading({
    super.key,
    required this.darkPart,
    required this.bluePart,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: darkPart,
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: AppColors.darkText,
              height: 1.2,
            ),
          ),
          TextSpan(
            text: bluePart,
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionSubtitle extends StatelessWidget {
  final String text;

  const SectionSubtitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 16,
        height: 1.6,
        color: AppColors.greyText,
      ),
    );
  }
}
