import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/portfolio_data.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/app_buttons.dart';
import '../widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionPadding(
      backgroundColor: AppColors.pageBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionEyebrow('EXPERIENCE'),
          const SizedBox(height: 16),
          const SectionHeading(darkPart: 'Work ', bluePart: 'Experience'),
          const SizedBox(height: 12),
          const SectionSubtitle(
            'Work experience and an internship where I built real, production-deployed applications.',
          ),
          const SizedBox(height: 48),
          ...List.generate(PortfolioData.experience.length, (index) {
            final entry = PortfolioData.experience[index];
            final isLast = index == PortfolioData.experience.length - 1;
            return _TimelineEntry(entry: entry, isLast: isLast);
          }),
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  final ExperienceEntry entry;
  final bool isLast;

  const _TimelineEntry({required this.entry, required this.isLast});

  @override
  Widget build(BuildContext context) {
    // Stack-based timeline avoids IntrinsicHeight, which was clipping card content.
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 8),
      child: Stack(
        children: [
          if (!isLast)
            Positioned(
              left: 7,
              top: 16,
              bottom: 0,
              child: Container(width: 2, color: AppColors.border),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: entry.isCurrent ? AppColors.primary : AppColors.white,
                  border: Border.all(
                    color: entry.isCurrent
                        ? AppColors.primary
                        : AppColors.mutedText,
                    width: 3,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
                  child: _ExperienceCard(entry: entry),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final ExperienceEntry entry;

  const _ExperienceCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile) ...[
            Text(
              entry.title,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  entry.date,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.greyText,
                  ),
                ),
                if (entry.isCurrent) const _CurrentBadge(),
              ],
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    entry.title,
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkText,
                    ),
                  ),
                ),
                Text(
                  entry.date,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.greyText,
                  ),
                ),
                if (entry.isCurrent) ...[
                  const SizedBox(width: 10),
                  const _CurrentBadge(),
                ],
              ],
            ),
          const SizedBox(height: 8),
          Text(
            entry.company,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          if (entry.intro != null) ...[
            const SizedBox(height: 14),
            Text(
              entry.intro!,
              style: GoogleFonts.inter(
                fontSize: 15,
                height: 1.6,
                color: AppColors.greyText,
              ),
            ),
          ],
          const SizedBox(height: 16),
          ...entry.bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '▸  ',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      b,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.55,
                        color: AppColors.greyText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: entry.tags.map((t) => TagChip(t)).toList(),
          ),
        ],
      ),
    );
  }
}

class _CurrentBadge extends StatelessWidget {
  const _CurrentBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.greenBadgeBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        'Current',
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.greenBadgeText,
        ),
      ),
    );
  }
}
