import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/nav_bar.dart';

class FooterSection extends StatelessWidget {
  final void Function(String section) onNavigate;

  const FooterSection({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return ColoredBox(
      color: AppColors.footerBg,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24,
              vertical: isMobile ? 48 : 64,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMobile)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _BrandColumn(),
                      const SizedBox(height: 36),
                      _LinkColumn(
                        title: 'NAVIGATION',
                        links: const [
                          'About',
                          'Experience',
                          'Skills',
                          'Projects',
                          'Contact',
                        ],
                        onTap: (l) => onNavigate(l.toLowerCase()),
                      ),
                      const SizedBox(height: 36),
                      _LinkColumn(
                        title: 'CONNECT',
                        links: const ['GitHub', 'LinkedIn', 'Email', 'Phone'],
                        onTap: _handleConnect,
                      ),
                    ],
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(flex: 5, child: _BrandColumn()),
                      Expanded(
                        flex: 3,
                        child: _LinkColumn(
                          title: 'NAVIGATION',
                          links: const [
                            'About',
                            'Experience',
                            'Skills',
                            'Projects',
                            'Contact',
                          ],
                          onTap: (l) => onNavigate(l.toLowerCase()),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: _LinkColumn(
                          title: 'CONNECT',
                          links: const [
                            'GitHub',
                            'LinkedIn',
                            'Email',
                            'Phone',
                          ],
                          onTap: _handleConnect,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 40),
                const Divider(color: Color(0xFF1E293B), height: 1),
                const SizedBox(height: 24),
                if (isMobile)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '© 2026 Chintan. All rights reserved.',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Built with ',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.mutedText,
                              ),
                            ),
                            TextSpan(
                              text: 'Flutter',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.sky,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      Text(
                        '© 2026 Chintan. All rights reserved.',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.mutedText,
                        ),
                      ),
                      const Spacer(),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Built with ',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.mutedText,
                              ),
                            ),
                            TextSpan(
                              text: 'Flutter',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.sky,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleConnect(String link) {
    switch (link.toLowerCase()) {
      case 'github':
        openGithub();
      case 'linkedin':
        openLinkedIn();
      case 'email':
        openEmail();
      case 'phone':
        openPhone();
    }
  }
}

class _BrandColumn extends StatelessWidget {
  const _BrandColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chintan.',
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Flutter Developer & Mobile App Specialist building cross-platform apps with clean UI/UX and real-world impact.',
          style: GoogleFonts.inter(
            fontSize: 14,
            height: 1.6,
            color: AppColors.mutedText,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _CircleIcon(icon: Icons.code, onTap: openGithub),
            const SizedBox(width: 10),
            _CircleIcon(
              icon: Icons.business_center_outlined,
              onTap: openLinkedIn,
            ),
            const SizedBox(width: 10),
            _CircleIcon(icon: Icons.email_outlined, onTap: openEmail),
          ],
        ),
      ],
    );
  }
}

class _CircleIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIcon({required this.icon, required this.onTap});

  @override
  State<_CircleIcon> createState() => _CircleIconState();
}

class _CircleIconState extends State<_CircleIcon> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          customBorder: const CircleBorder(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _hovered ? AppColors.sky : const Color(0xFF334155),
              ),
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : Colors.transparent,
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: _hovered ? AppColors.sky : AppColors.mutedText,
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkColumn extends StatelessWidget {
  final String title;
  final List<String> links;
  final void Function(String) onTap;

  const _LinkColumn({
    required this.title,
    required this.links,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _FooterLink(label: link, onTap: () => onTap(link)),
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterLink({required this.label, required this.onTap});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: _hovered ? Colors.white : AppColors.mutedText,
          ),
        ),
      ),
    );
  }
}
