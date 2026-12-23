import '../domain/models/experience_entry.dart';
import '../domain/models/hero_models.dart';
import '../domain/models/portfolio_profile.dart';
import '../domain/models/project.dart';
import '../domain/models/skill_group.dart';

/// Single editable source of truth for all portfolio content and links.
///
/// Update [linkedinUrl], [email], and [resumeUrl] with verified public values
/// before publishing.
abstract final class PortfolioData {
  static const String name = 'Vijay Pamu';
  static const String githubUrl = 'https://github.com/Vjy-p';
  static const String linkedinUrl =
      ''; // Add your verified LinkedIn profile URL.
  static const String email = ''; // Add a public contact email if desired.
  static const String resumeUrl = ''; // Add a hosted PDF resume URL.

  static const PortfolioProfile profile = PortfolioProfile(
    appTitle: 'Vijay Pamu | Flutter Developer',
    name: name,
    monogram: 'VP',
    heroStatus: 'FLUTTER DEVELOPER  /  OPEN TO FULL-TIME ROLES',
    heroTitlePrefix: 'Ideas into apps.\nPixels into',
    heroTitleHighlight: 'experiences.',
    heroSummary:
        'I’m Vijay Pamu — a Flutter Developer with 3+ years of experience shaping ideas into expressive, production-ready Android and iOS experiences. I care about the details, from the first interaction to the final release.',
    heroMetrics: [
      HeroMetric(value: '3+', label: 'YEARS EXPERIENCE'),
      HeroMetric(value: '6', label: 'FEATURED PROJECTS'),
      HeroMetric(value: 'iOS + ANDROID', label: 'PLATFORMS'),
    ],
    heroCodeEntries: [
      CodeSnippetEntry(key: 'name', value: 'Vijay Pamu'),
      CodeSnippetEntry(key: 'role', value: 'Flutter Developer'),
      CodeSnippetEntry(key: 'experience', value: '3+ years'),
      CodeSnippetEntry(key: 'focus', value: 'Mobile experiences'),
      CodeSnippetEntry(key: 'mindset', value: 'Build. Ship. Improve.'),
      CodeSnippetEntry(
        key: 'superpower',
        value: 'Turning complexity into clarity',
      ),
    ],
    aboutBio:
        'I’m a Flutter developer focused on building reliable, intuitive applications from the first screen to release. I enjoy solving product problems, crafting reusable interfaces, integrating services, and refining the details that make an app feel complete.\n\nMy experience spans social and community products, multiplayer games, real-time experiences, authentication, maps, notifications, and app-store delivery.',
    aboutFacts: [
      ProfileFact(label: 'BASED IN', value: 'Hyderabad, India'),
      ProfileFact(
        label: 'SPECIALITY',
        value: 'Flutter · Dart · Mobile apps',
      ),
      ProfileFact(
        label: 'WORK PREFERENCE',
        value: 'Hyderabad onsite · Elsewhere remote',
      ),
      ProfileFact(label: 'AVAILABILITY', value: 'Open to full-time roles'),
    ],
    githubUrl: githubUrl,
    linkedinUrl: linkedinUrl,
    email: email,
    resumeUrl: resumeUrl,
    locationLine:
        'Hyderabad, India  ·  Onsite in Hyderabad  ·  Remote elsewhere',
    experiences: _experiences,
    projects: _projects,
    skillGroups: _skillGroups,
  );

  static const List<ExperienceEntry> _experiences = [
    ExperienceEntry(
      period: 'JUN 2025 — SEP 2026',
      role: 'Flutter Developer',
      company: 'Podiem App',
      type: 'Freelance',
      detail:
          'Contributed to the Podiem product as it evolved into a movie-focused social community, with features for reviews, ratings, discussions, discovery and creator profiles.',
    ),
    ExperienceEntry(
      period: 'MAR 2024 — MAY 2025',
      role: 'Associate Flutter Developer',
      company: 'Wielabs Technologies',
      type: 'Full-time',
      detail:
          'Worked on Flutter application development, reusable UI, integrations and delivery. The company later shut down due to financial issues.',
    ),
    ExperienceEntry(
      period: 'SEP 2022 — JAN 2024',
      role: 'Jr Flutter Developer',
      company: 'Mtouch Labs Pvt Ltd',
      type: 'Full-time',
      detail:
          'Built and maintained Flutter application features, collaborating on implementation, debugging and release-focused development.',
    ),
  ];

  static const List<Project> _projects = [
    Project(
      name: 'Podiem',
      subtitle: 'MOVIE COMMUNITY · SOCIAL',
      category: ProjectCategory.communityAndLearning,
      description:
          'A movie-first community where people discover films, publish reviews and ratings, join conversations around trending titles, and explore creator profiles.',
      tags: ['Flutter', 'GetX', 'Firebase', 'Google Maps'],
      links: [
        ProjectLink('WEBSITE', 'https://thepodiem.com/'),
        ProjectLink(
          'ANDROID',
          'https://play.google.com/store/apps/details?id=com.podiem.ai',
        ),
        ProjectLink('APP STORE', 'https://apps.apple.com/app/id6738736884'),
      ],
    ),
    Project(
      name: 'Housie',
      subtitle: 'MULTIPLAYER GAME',
      category: ProjectCategory.games,
      description:
          'A digital Tambola game where players can play solo, connect with nearby friends or join online rooms. Numbers are called during a session and tickets are checked against winning patterns, with game updates and result notifications.',
      tags: ['Flutter', 'GetX', 'Supabase', 'FCM'],
      links: [
        ProjectLink(
          'PROJECT WEBSITE',
          'https://vjy-p.github.io/housie-website/',
        ),
      ],
    ),
    Project(
      name: 'Card Game',
      subtitle: 'ONLINE MULTIPLAYER GAME',
      category: ProjectCategory.games,
      description:
          'A turn-based card experience where players create or join rooms, receive cards and play through rounds with other participants. Offline matches are also available against computer-controlled opponents.',
      tags: ['Flutter', 'Supabase', 'Realtime', 'GetX'],
      links: [
        ProjectLink('LIVE WEB', 'https://cardgame-ec818.web.app'),
        ProjectLink('GITHUB', 'https://github.com/Vjy-p/card_game'),
      ],
    ),
    Project(
      name: 'Inventory Pro',
      subtitle: 'INVENTORY & ORDER MANAGEMENT',
      category: ProjectCategory.businessAndShopping,
      description:
          'A business operations app for managing products, stock levels, incoming orders and staff activity. Team members work through role-based access, follow order progress as it changes, and receive updates so day-to-day inventory tasks stay organised.',
      tags: ['Flutter', 'Role-based Access', 'REST APIs', 'Notifications'],
      links: [],
    ),
    Project(
      name: 'Money Minds',
      subtitle: 'DIGITAL LEARNING PLATFORM',
      category: ProjectCategory.communityAndLearning,
      description:
          'A learning platform that organises educational video lessons into a structured experience. Learners can stream lessons and continue with cached content, while administrators manage learning material and the course experience.',
      tags: ['Flutter', 'Video Streaming', 'Caching', 'LMS'],
      links: [],
    ),
    Project(
      name: 'NutsBite',
      subtitle: 'GROCERY · E-COMMERCE',
      category: ProjectCategory.businessAndShopping,
      description:
          'An online store for dry fruits, berries, millets, seeds and spices. Customers browse the product catalogue, explore item details, add selections to a cart, place orders and follow the purchase flow through delivery.',
      tags: ['Flutter', 'E-commerce', 'Cart & Checkout', 'Payments'],
      links: [
        ProjectLink(
          'GOOGLE PLAY',
          'https://play.google.com/store/apps/details?id=com.nutsbite',
        ),
      ],
    ),
  ];

  static const List<SkillGroup> _skillGroups = [
    SkillGroup(
      title: 'CORE DEVELOPMENT',
      skills: [
        'Flutter',
        'Dart',
        'Responsive UI',
        'Reusable widgets',
        'Performance optimisation',
      ],
    ),
    SkillGroup(
      title: 'STATE & ARCHITECTURE',
      skills: [
        'GetX',
        'Provider',
        'MVC',
        'MVVM',
        'Clean code practices',
      ],
    ),
    SkillGroup(
      title: 'BACKEND & INTEGRATIONS',
      skills: [
        'REST APIs',
        'WebSockets / Sockets',
        'Firebase',
        'Supabase',
        'Google Maps',
        'Deep links',
      ],
    ),
    SkillGroup(
      title: 'DELIVERY & TOOLING',
      skills: [
        'Git / GitHub',
        'Crashlytics',
        'Sentry',
        'Play Store',
        'App Store',
        'Hive',
        'SharedPreferences',
      ],
    ),
  ];
}
