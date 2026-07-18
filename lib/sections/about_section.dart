import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/portfolio_data.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/app_buttons.dart';
import '../widgets/section_header.dart';

class AboutSection extends StatelessWidget {
  final VoidCallback onGetInTouch;
  final VoidCallback onViewProjects;

  const AboutSection({
    super.key,
    required this.onGetInTouch,
    required this.onViewProjects,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return SectionPadding(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionEyebrow('ABOUT ME'),
          const SizedBox(height: 16),
          const SectionHeading(darkPart: 'A bit about ', bluePart: 'me'),
          const SizedBox(height: 12),
          const SectionSubtitle(
            'Flutter developer passionate about clean UI/UX and apps that real users love.',
          ),
          const SizedBox(height: 48),
          if (isMobile)
            Column(
              children: [
                const _AboutAvatar(),
                const SizedBox(height: 32),
                _AboutCopy(
                  onGetInTouch: onGetInTouch,
                  onViewProjects: onViewProjects,
                  showButtons: false,
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 4, child: _AboutAvatar()),
                const SizedBox(width: 48),
                Expanded(
                  flex: 6,
                  child: _AboutCopy(
                    onGetInTouch: onGetInTouch,
                    onViewProjects: onViewProjects,
                    showButtons: false,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 40),
          const _StatCardsGrid(),
          const SizedBox(height: 32),
          const _ContactInfoCard(),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              GradientButton(
                label: 'Get In Touch',
                trailingIcon: Icons.arrow_forward,
                onPressed: onGetInTouch,
              ),
              OutlinedAppButton(
                label: 'View Projects',
                onPressed: onViewProjects,
              ),
            ],
          ),
          const SizedBox(height: 40),
          const _EducationRow(),
        ],
      ),
    );
  }
}

class _AboutAvatar extends StatelessWidget {
  const _AboutAvatar();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 280,
        height: 280,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 280,
              height: 280,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                'CS',
                style: GoogleFonts.inter(
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
            Positioned(
              right: -12,
              bottom: -12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  children: [
                    Text(
                      '4+',
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Months Exp.',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.greyText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutCopy extends StatelessWidget {
  final VoidCallback onGetInTouch;
  final VoidCallback onViewProjects;
  final bool showButtons;

  const _AboutCopy({
    required this.onGetInTouch,
    required this.onViewProjects,
    this.showButtons = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Building mobile apps people enjoy using',
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "I'm a proactive Flutter developer currently at Sunray DataLinlk Pvt. Ltd., with prior experience at Nexon Software Solutions (Rajkot) and an internship at Brands.Live (Ahmedabad). I specialise in cross-platform mobile development, offline-first apps, real-time location services, and production-grade business & mobility ecosystems.",
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.6,
            color: AppColors.greyText,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Currently pursuing MCA at Noble University (Expected 2026), with a BCA from Bhakta Kavi Narsinh Mehta University (2021-2024). Passionate about clean UI/UX, state management, and delivering apps that real users love.',
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.6,
            color: AppColors.greyText,
          ),
        ),
        if (showButtons) ...[
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              GradientButton(
                label: 'Get In Touch',
                trailingIcon: Icons.arrow_forward,
                onPressed: onGetInTouch,
              ),
              OutlinedAppButton(
                label: 'View Projects',
                onPressed: onViewProjects,
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _StatCardsGrid extends StatelessWidget {
  const _StatCardsGrid();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width < 600 ? 2 : 4;
    final stats = const [
      ('5', 'Projects Built'),
      ('1', 'Internship'),
      ('MCA', 'Noble University'),
      ('40%', 'ETA Bug Reduction'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: width < 600 ? 1.4 : 1.6,
      ),
      itemBuilder: (context, index) {
        final s = stats[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.pageBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                s.$1,
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                s.$2,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.greyText,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  const _ContactInfoCard();

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final items = const [
      ('NAME', 'Chintan Savsani'),
      ('EMAIL', PortfolioLinks.email),
      ('PHONE', PortfolioLinks.phoneDisplay),
      ('LOCATION', PortfolioLinks.location),
      ('GITHUB', PortfolioLinks.githubDisplay),
      ('AVAILABILITY', 'Open to opportunities'),
    ];

    Widget infoCell((String, String) item) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.$1,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.$2,
              style: GoogleFonts.inter(
                fontSize: 15,
                color: AppColors.greyText,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: AppColors.cardShadow,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  infoCell(items[i]),
                  if (i < items.length - 1) const SizedBox(height: 16),
                ],
              ],
            )
          : Column(
              children: [
                for (var i = 0; i < items.length; i += 2)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i + 2 < items.length ? 20 : 0,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: infoCell(items[i])),
                        const SizedBox(width: 24),
                        Expanded(
                          child: i + 1 < items.length
                              ? infoCell(items[i + 1])
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

class _EducationRow extends StatelessWidget {
  const _EducationRow();

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final cards = PortfolioData.education
        .map((e) => _EducationCard(item: e))
        .toList();

    if (isMobile) {
      return Column(
        children: [
          cards[0],
          const SizedBox(height: 16),
          cards[1],
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: cards[0]),
        const SizedBox(width: 16),
        Expanded(child: cards[1]),
      ],
    );
  }
}

class _EducationCard extends StatelessWidget {
  final EducationItem item;

  const _EducationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppColors.cardShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.icon, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.institution,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.years,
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
    );
  }
}
