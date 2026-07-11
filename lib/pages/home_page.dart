import 'package:flutter/material.dart';

import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../theme/app_colors.dart';
import '../widgets/nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();

  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final ctx = key.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
      alignment: 0.05,
    );
  }

  void _navigateTo(String section) {
    switch (section) {
      case 'about':
        _scrollTo(_aboutKey);
      case 'experience':
        _scrollTo(_experienceKey);
      case 'skills':
        _scrollTo(_skillsKey);
      case 'projects':
        _scrollTo(_projectsKey);
      case 'contact':
        _scrollTo(_contactKey);
      default:
        _scrollTo(_heroKey);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.pageBg,
      endDrawer: MobileNavDrawer(onNavigate: _navigateTo),
      body: Column(
        children: [
          PortfolioNavBar(
            onNavigate: _navigateTo,
            onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  KeyedSubtree(
                    key: _heroKey,
                    child: HeroSection(
                      onViewProjects: () => _navigateTo('projects'),
                      onContact: () => _navigateTo('contact'),
                    ),
                  ),
                  KeyedSubtree(
                    key: _aboutKey,
                    child: AboutSection(
                      onGetInTouch: () => _navigateTo('contact'),
                      onViewProjects: () => _navigateTo('projects'),
                    ),
                  ),
                  KeyedSubtree(
                    key: _experienceKey,
                    child: const ExperienceSection(),
                  ),
                  KeyedSubtree(
                    key: _skillsKey,
                    child: SkillsSection(
                      onSeeMyWork: () => _navigateTo('projects'),
                    ),
                  ),
                  KeyedSubtree(
                    key: _projectsKey,
                    child: const ProjectsSection(),
                  ),
                  KeyedSubtree(
                    key: _contactKey,
                    child: const ContactSection(),
                  ),
                  FooterSection(onNavigate: _navigateTo),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
