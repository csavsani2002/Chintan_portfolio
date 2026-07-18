class PortfolioLinks {
  static const String email = 'chintansavsani1234@gmail.com';
  static const String phone = '+919727677388';
  static const String phoneDisplay = '+91 97276 77388';
  static const String github = 'https://github.com/csavsani2002';
  static const String githubDisplay = 'github.com/csavsani2002';
  // Update with your real LinkedIn profile URL
  static const String linkedIn = 'https://www.linkedin.com/in/chintan-savsani';
  static const String location = 'Rajkot, Gujarat';
  static const String locationFull = 'Rajkot, Gujarat, India';
}

class SkillItem {
  final String name;
  final double percent;

  const SkillItem(this.name, this.percent);
}

class ExperienceEntry {
  final String title;
  final String date;
  final String company;
  final String? intro;
  final List<String> bullets;
  final List<String> tags;
  final bool isCurrent;

  const ExperienceEntry({
    required this.title,
    required this.date,
    required this.company,
    this.intro,
    required this.bullets,
    required this.tags,
    this.isCurrent = false,
  });
}

enum ProjectCategory { all, mobile, personal, client }

class ProjectItem {
  final String emoji;
  final String badge;
  final String title;
  final String description;
  final List<String> tags;
  final ProjectCategory category;

  const ProjectItem({
    required this.emoji,
    required this.badge,
    required this.title,
    required this.description,
    required this.tags,
    required this.category,
  });
}

class EducationItem {
  final String icon;
  final String title;
  final String institution;
  final String years;

  const EducationItem({
    required this.icon,
    required this.title,
    required this.institution,
    required this.years,
  });
}

class PortfolioData {
  static const List<SkillItem> coreSkills = [
    SkillItem('Flutter (Cross-platform)', 88),
    SkillItem('Dart', 85),
    SkillItem('Firebase (Auth, Firestore, FCM)', 82),
    SkillItem('GetX State Management', 80),
    SkillItem('Google Maps SDK & Live Tracking', 78),
    SkillItem('REST APIs & WebSockets', 75),
  ];

  static const List<String> toolsAndLanguages = [
    'Git / GitHub',
    'Figma',
    'Agile / Scrum',
    'Material Design 3',
    'Java',
    'Python',
    'Kotlin',
    'PHP',
    'OCR APIs',
    'Firebase FCM',
    'CI/CD',
    'Flutter Flavors',
    'Provider',
    'SQLite',
  ];

  static const List<ExperienceEntry> experience = [
    ExperienceEntry(
      title: 'Flutter Developer',
      date: 'Apr 2026 – Present',
      company: 'Sunray DataLinlk Pvt. Ltd.',
      isCurrent: true,
      intro:
          'Building cross-platform Flutter applications for business and data-driven products at Sunray DataLinlk.',
      bullets: [
        'Develop and maintain production Flutter apps across Android, iOS, and web targets.',
        'Implement clean architecture with Provider state management and offline-capable local storage.',
        'Collaborate on feature delivery, code reviews, and sprint-based Agile workflows.',
        'Integrate Firebase services, REST APIs, and responsive Material UI for real-world business use cases.',
      ],
      tags: ['Flutter', 'Dart', 'Provider', 'Firebase', 'SQLite', 'REST APIs'],
    ),
    ExperienceEntry(
      title: 'Junior Developer',
      date: 'Feb 2026 – Apr 2026',
      company: 'Nexon Software Solutions Pvt. Ltd. · Rajkot, Gujarat',
      intro:
          'Nexon builds white-label mobility and logistics platforms. Flagship products include PayGo (ride-hailing & parcel delivery super-app) and TaxiPlus / Slay (branded variants for regional transport operators).',
      bullets: [
        'Developed and maintained the PayGo Rider and PayGo Driver Flutter apps from Figma designs to production APKs.',
        'Integrated Google Maps SDK — real-time polyline routing, live vehicle tracking, ETA computation, and geofencing.',
        'Implemented Firebase OTP authentication, push notifications (FCM), and Firestore-backed trip records.',
        'Built WebSocket-powered bid/accept flow enabling sub-second request handshakes between rider and driver apps.',
        'Delivered UI for TaxiPlus and Slay white-label variants — custom branding, splash screens, and colour themes per client spec.',
        'Resolved critical location-tracking drift bugs, reducing incorrect ETA reports by an estimated 40%.',
        'Maintained Git feature-branch workflow; participated in daily stand-ups and sprint retrospectives.',
      ],
      tags: [
        'Flutter',
        'GetX',
        'Firebase',
        'Google Maps',
        'WebSockets',
        'Dart',
      ],
    ),
    ExperienceEntry(
      title: 'Flutter Intern',
      date: 'Apr 2024 – Jul 2024',
      company: 'Brands.Live · Ahmedabad, Gujarat',
      bullets: [
        'Built and refined Flutter UI screens from Figma designs for a live client-facing product.',
        'Learned and applied GetX state management for navigation, reactive UI, and API-driven screens.',
        'Integrated REST APIs and handled loading, error, and empty states for a smoother user experience.',
        'Collaborated with designers and senior developers in Agile sprints, stand-ups, and code reviews.',
        'Contributed bug fixes and polish that shipped to production during the internship period.',
      ],
      tags: ['Flutter', 'Dart', 'GetX', 'REST APIs', 'Figma', 'Agile'],
    ),
  ];

  static const List<ProjectItem> projects = [
    ProjectItem(
      emoji: '🧾',
      badge: 'DEMO READY',
      title: 'HisabMitra — Billing & Ledger App',
      description:
          'Cross-platform Flutter app for Indian shops and SMEs to manage sales, purchases, payments, party ledger, and business reports — offline-first with Firebase Auth and local SQLite. Replaces manual khata with digital vouchers, unified party statements, dashboard analytics, and PDF exports.',
      tags: [
        'Flutter',
        'Provider',
        'SQLite',
        'Firebase',
        'fl_chart',
        'PDF',
      ],
      category: ProjectCategory.personal,
    ),
    ProjectItem(
      emoji: '🚗',
      badge: 'PRODUCTION',
      title: 'PayGo — Rider & Driver Apps',
      description:
          'Production ride-hailing & parcel delivery super-app. Two Flutter apps (Rider + Driver) communicating in real time over WebSockets backed by Firebase.',
      tags: [
        'Flutter',
        'GetX',
        'Firebase',
        'Google Maps',
        'WebSockets',
        'Dart',
      ],
      category: ProjectCategory.mobile,
    ),
    ProjectItem(
      emoji: '🏷️',
      badge: 'CLIENT PROJECT',
      title: 'TaxiPlus & Slay — White-Label Variants',
      description:
          'Client-branded deployments of PayGo for regional transport operators in Gujarat. Full re-skin, custom feature toggles, and independent release pipelines.',
      tags: [
        'Flutter Flavors',
        'GetX',
        'Firebase',
        'Custom Theming',
        'CI/CD',
      ],
      category: ProjectCategory.client,
    ),
    ProjectItem(
      emoji: '📷',
      badge: 'PERSONAL',
      title: 'OTR Recognition — OCR App',
      description:
          'Flutter utility app that extracts editable text from photos and screenshots using an OCR API. Camera capture or gallery upload — text returned in under a second.',
      tags: ['Flutter', 'OCR API', 'REST', 'Image Picker', 'Dart'],
      category: ProjectCategory.personal,
    ),
    ProjectItem(
      emoji: '📒',
      badge: 'CLIENT PROJECT',
      title: 'Chokho Hisab — Offline Accounting App',
      description:
          'Offline-first Flutter accounting app for shopkeepers, service providers, and personal users with English, Gujarati, and Hindi localization. Profile-based UX, SQLite/Drift, voice entry, and WhatsApp bill sharing.',
      tags: [
        'Flutter',
        'Riverpod',
        'Drift',
        'SQLite',
        'go_router',
        'Localization',
      ],
      category: ProjectCategory.client,
    ),
  ];

  static const List<EducationItem> education = [
    EducationItem(
      icon: '🎓',
      title: 'Master of Computer Applications (MCA)',
      institution: 'Noble University, Junagadh',
      years: '2024 – 2026 (Expected)',
    ),
    EducationItem(
      icon: '📚',
      title: 'Bachelor of Computer Applications (BCA)',
      institution: 'Bhakta Kavi Narsinh Mehta University',
      years: '2021 – 2024',
    ),
  ];
}
