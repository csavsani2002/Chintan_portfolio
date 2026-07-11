import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/portfolio_data.dart';
import '../theme/app_colors.dart';
import '../utils/launch_utils.dart';
import '../utils/responsive.dart';
import '../widgets/app_buttons.dart';
import '../widgets/section_header.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _detailsCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _detailsCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final subject = _subjectCtrl.text.trim();
    final details = _detailsCtrl.text.trim();

    final body = StringBuffer();
    if (name.isNotEmpty) body.writeln('Name: $name');
    if (email.isNotEmpty) body.writeln('Email: $email');
    if (details.isNotEmpty) {
      body.writeln();
      body.writeln(details);
    }

    await launchEmail(
      PortfolioLinks.email,
      subject: subject.isEmpty ? 'Portfolio inquiry' : subject,
      body: body.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return SectionPadding(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(darkPart: 'Get In ', bluePart: 'Touch'),
          const SizedBox(height: 12),
          const SectionSubtitle(
            "Have a question or want to work together? I'd love to hear from you.",
          ),
          const SizedBox(height: 48),
          if (isMobile)
            Column(
              children: [
                const _SayHello(),
                const SizedBox(height: 32),
                _ContactForm(
                  nameCtrl: _nameCtrl,
                  emailCtrl: _emailCtrl,
                  subjectCtrl: _subjectCtrl,
                  detailsCtrl: _detailsCtrl,
                  onSend: _sendMessage,
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 4, child: _SayHello()),
                const SizedBox(width: 40),
                Expanded(
                  flex: 6,
                  child: _ContactForm(
                    nameCtrl: _nameCtrl,
                    emailCtrl: _emailCtrl,
                    subjectCtrl: _subjectCtrl,
                    detailsCtrl: _detailsCtrl,
                    onSend: _sendMessage,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _SayHello extends StatelessWidget {
  const _SayHello();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Say hello',
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Whether it's a project, a question, or just a chat — my inbox is always open.",
          style: GoogleFonts.inter(
            fontSize: 15,
            height: 1.6,
            color: AppColors.greyText,
          ),
        ),
        const SizedBox(height: 24),
        _InfoRow(
          icon: Icons.email_outlined,
          label: 'EMAIL',
          value: PortfolioLinks.email,
          onTap: () => launchEmail(PortfolioLinks.email),
        ),
        const SizedBox(height: 12),
        _InfoRow(
          icon: Icons.phone_outlined,
          label: 'PHONE',
          value: PortfolioLinks.phoneDisplay,
          onTap: () => launchPhone(PortfolioLinks.phone),
        ),
        const SizedBox(height: 12),
        const _InfoRow(
          icon: Icons.location_on_outlined,
          label: 'LOCATION',
          value: PortfolioLinks.locationFull,
        ),
        const SizedBox(height: 12),
        _InfoRow(
          icon: Icons.code,
          label: 'GITHUB',
          value: PortfolioLinks.githubDisplay,
          onTap: () => launchExternalUrl(PortfolioLinks.github),
        ),
        const SizedBox(height: 24),
        const _OpenToOpportunitiesCard(),
      ],
    );
  }
}

class _InfoRow extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  State<_InfoRow> createState() => _InfoRowState();
}

class _InfoRowState extends State<_InfoRow> {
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
          borderRadius: BorderRadius.circular(14),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _hovered ? AppColors.badgeBg : AppColors.pageBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Icon(widget.icon, size: 22, color: AppColors.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.value,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.darkText,
                        ),
                      ),
                    ],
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

class _OpenToOpportunitiesCard extends StatefulWidget {
  const _OpenToOpportunitiesCard();

  @override
  State<_OpenToOpportunitiesCard> createState() =>
      _OpenToOpportunitiesCardState();
}

class _OpenToOpportunitiesCardState extends State<_OpenToOpportunitiesCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, child) {
              return Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF4ADE80)
                      .withValues(alpha: 0.5 + _pulse.value * 0.5),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4ADE80)
                          .withValues(alpha: 0.4 * _pulse.value),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Open to Opportunities',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Full-time, part-time, or contract',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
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

class _ContactForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController subjectCtrl;
  final TextEditingController detailsCtrl;
  final VoidCallback onSend;

  const _ContactForm({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.subjectCtrl,
    required this.detailsCtrl,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        children: [
          if (isMobile) ...[
            _Field(label: 'Full Name', hint: 'Your name', controller: nameCtrl),
            const SizedBox(height: 16),
            _Field(
              label: 'Email Address',
              hint: 'your@email.com',
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
            ),
          ] else
            Row(
              children: [
                Expanded(
                  child: _Field(
                    label: 'Full Name',
                    hint: 'Your name',
                    controller: nameCtrl,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _Field(
                    label: 'Email Address',
                    hint: 'your@email.com',
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 16),
          _Field(
            label: 'Subject',
            hint: "What's this about?",
            controller: subjectCtrl,
          ),
          const SizedBox(height: 16),
          _Field(
            label: 'Project Details',
            hint: 'Tell me about your project, timeline, and budget...',
            controller: detailsCtrl,
            maxLines: 5,
          ),
          const SizedBox(height: 24),
          GradientButton(
            label: 'Send Message',
            leadingIcon: Icons.send_rounded,
            fullWidth: true,
            onPressed: onSend,
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;

  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: GoogleFonts.inter(fontSize: 15, color: AppColors.darkText),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.mutedText,
            ),
            filled: true,
            fillColor: AppColors.pageBg,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
