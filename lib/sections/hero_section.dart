import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/app_buttons.dart';
import '../widgets/nav_bar.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContact;

  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return SectionPadding(
      backgroundColor: AppColors.pageBg,
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroLeft(
                  onViewProjects: onViewProjects,
                  onContact: onContact,
                ),
                const SizedBox(height: 40),
                const _HeroCard(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: _HeroLeft(
                    onViewProjects: onViewProjects,
                    onContact: onContact,
                  ),
                ),
                const SizedBox(width: 48),
                const Expanded(flex: 5, child: _HeroCard()),
              ],
            ),
    );
  }
}

class _HeroLeft extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContact;

  const _HeroLeft({
    required this.onViewProjects,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hello, I'm",
          style: GoogleFonts.inter(
            fontSize: 16,
            color: AppColors.greyText,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Chintan\nSavsani',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 42 : 56,
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkText,
                  height: 1.1,
                ),
              ),
              TextSpan(
                text: ' •',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 42 : 56,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Flutter Developer & Mobile App Specialist',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Proactive Flutter developer with hands-on experience building cross-platform mobile apps — from offline-first billing & ledger systems to real-time ride-hailing ecosystems and clean, responsive UIs that real users love.',
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.6,
            color: AppColors.greyText,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            GradientButton(
              label: 'View Projects',
              trailingIcon: Icons.arrow_forward,
              onPressed: onViewProjects,
            ),
            OutlinedAppButton(
              label: 'Contact Me',
              onPressed: onContact,
            ),
          ],
        ),
        const SizedBox(height: 36),
        const _StatsRow(),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final stats = const [
      ('6+', 'Months Experience'),
      ('5', 'Projects Built'),
      ('1', 'Internship'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 420;
        return Row(
          children: [
            for (var i = 0; i < stats.length; i++) ...[
              Expanded(
                child: _StatItem(
                  value: stats[i].$1,
                  label: stats[i].$2,
                  compact: compact,
                ),
              ),
              if (i < stats.length - 1)
                Container(width: 1, height: 40, color: AppColors.border),
            ],
          ],
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final bool compact;

  const _StatItem({
    required this.value,
    required this.label,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: compact ? 22 : 28,
              fontWeight: FontWeight.w800,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: compact ? 11 : 13,
              color: AppColors.greyText,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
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
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'CS',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chintan Savsani',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Flutter Developer · Rajkot, Gujarat',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.greyText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: AppColors.border, height: 1),
          ),
          Text(
            'Specialised in cross-platform mobile development, real-time location services, and production-grade ride-hailing ecosystems.',
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.6,
              color: AppColors.greyText,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'TECH STACK',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 10),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              TagChip('Flutter'),
              TagChip('Dart'),
              TagChip('Firebase'),
              TagChip('GetX'),
              TagChip('Google Maps SDK'),
              TagChip('WebSockets'),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: AppColors.border, height: 1),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              SocialPillButton(
                icon: Icons.code,
                label: 'GitHub',
                onTap: openGithub,
              ),
              SocialPillButton(
                icon: Icons.business_center_outlined,
                label: 'LinkedIn',
                onTap: openLinkedIn,
              ),
              SocialPillButton(
                icon: Icons.email_outlined,
                label: 'Email',
                onTap: openEmail,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
