import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/portfolio_data.dart';
import '../theme/app_colors.dart';
import '../utils/launch_utils.dart';
import '../utils/responsive.dart';

class PortfolioNavBar extends StatelessWidget {
  final void Function(String section) onNavigate;
  final VoidCallback? onMenuTap;

  const PortfolioNavBar({
    super.key,
    required this.onNavigate,
    this.onMenuTap,
  });

  static const links = [
    'About',
    'Experience',
    'Skills',
    'Projects',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Material(
      color: AppColors.white,
      elevation: 0,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  Text(
                    'Chintan',
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const Spacer(),
                  if (isMobile)
                    IconButton(
                      onPressed: onMenuTap,
                      icon: const Icon(Icons.menu, color: AppColors.darkText),
                    )
                  else
                    Row(
                      children: [
                        for (final link in links) ...[
                          _NavLink(
                            label: link,
                            onTap: () => onNavigate(link.toLowerCase()),
                          ),
                          if (link != links.last) const SizedBox(width: 8),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            widget.label,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: _hovered ? AppColors.primary : AppColors.greyText,
            ),
          ),
        ),
      ),
    );
  }
}

class MobileNavDrawer extends StatelessWidget {
  final void Function(String section) onNavigate;

  const MobileNavDrawer({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Chintan',
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const Divider(height: 1),
            for (final link in PortfolioNavBar.links)
              ListTile(
                title: Text(
                  link,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkText,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  onNavigate(link.toLowerCase());
                },
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                PortfolioLinks.email,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.greyText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SocialPillButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const SocialPillButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<SocialPillButton> createState() => _SocialPillButtonState();
}

class _SocialPillButtonState extends State<SocialPillButton> {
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
          borderRadius: BorderRadius.circular(999),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: _hovered ? AppColors.primary : AppColors.border,
              ),
              color: _hovered
                  ? AppColors.badgeBg
                  : AppColors.white,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  size: 16,
                  color: _hovered ? AppColors.primary : AppColors.greyText,
                ),
                const SizedBox(width: 6),
                Text(
                  widget.label,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: _hovered ? AppColors.primary : AppColors.darkText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void openGithub() => launchExternalUrl(PortfolioLinks.github);
void openLinkedIn() => launchExternalUrl(PortfolioLinks.linkedIn);
void openEmail() => launchEmail(PortfolioLinks.email);
void openPhone() => launchPhone(PortfolioLinks.phone);
