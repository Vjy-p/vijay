import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vijay/core/services/link_launcher.dart';
import 'package:vijay/features/portfolio/domain/models/experience_entry.dart';
import 'package:vijay/features/portfolio/domain/models/hero_models.dart';
import 'package:vijay/features/portfolio/domain/models/portfolio_profile.dart';
import 'package:vijay/features/portfolio/domain/models/project.dart';
import 'package:vijay/features/portfolio/domain/models/skill_group.dart';
import 'package:vijay/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'package:vijay/main.dart';

class _FakeLinkLauncher implements LinkLauncher {
  _FakeLinkLauncher({this.result = true});

  final bool result;
  final List<String> openedUrls = [];
  final List<String> openedEmails = [];

  @override
  Future<bool> openUrl(String url) async {
    openedUrls.add(url);
    return result;
  }

  @override
  Future<bool> openEmail(String email) async {
    openedEmails.add(email);
    return result;
  }
}

class _FakePortfolioRepository implements PortfolioRepository {
  const _FakePortfolioRepository();

  static const PortfolioProfile testProfile = PortfolioProfile(
    appTitle: 'Alex Rivera | Flutter Developer',
    name: 'Alex Rivera',
    monogram: 'AR',
    heroStatus: 'FLUTTER DEVELOPER',
    heroTitlePrefix: 'Ideas into apps.\nPixels into',
    heroTitleHighlight: 'experiences.',
    heroSummary: 'Building responsive Flutter apps for mobile and web.',
    heroMetrics: [
      HeroMetric(value: '3+', label: 'YEARS EXPERIENCE'),
      HeroMetric(value: '4', label: 'FEATURED PROJECTS'),
    ],
    heroCodeEntries: [
      CodeSnippetEntry(key: 'name', value: 'Alex Rivera'),
      CodeSnippetEntry(key: 'role', value: 'Flutter Developer'),
    ],
    aboutBio: 'Passionate Flutter engineer focused on craft and reliability.',
    aboutFacts: [ProfileFact(label: 'BASED IN', value: 'Test City')],
    githubUrl: 'https://github.com/example',
    linkedinUrl: 'https://www.linkedin.com/in/example/',
    email: 'hello@example.com',
    resumeUrl: 'https://example.com/resume.pdf',
    locationLine: 'Test City · Remote',
    experiences: [
      ExperienceEntry(
        period: '2024 — 2026',
        role: 'Flutter Developer',
        company: 'Acme Apps',
        type: 'Full-time',
        detail: 'Built cross-platform mobile and web experiences.',
      ),
    ],
    projects: [
      Project(
        name: 'Podiem',
        subtitle: 'MOVIE COMMUNITY · SOCIAL',
        category: ProjectCategory.communityAndLearning,
        description: 'A community platform for film fans.',
        tags: ['Flutter', 'Firebase'],
        links: [ProjectLink('WEBSITE', 'https://example.com/podiem')],
      ),
      Project(
        name: 'NutsBite',
        subtitle: 'GROCERY · E-COMMERCE',
        category: ProjectCategory.businessAndShopping,
        description: 'An online grocery store.',
        tags: ['Flutter', 'Payments'],
        links: [],
      ),
      Project(
        name: 'Housie',
        subtitle: 'MULTIPLAYER GAME',
        category: ProjectCategory.games,
        description: 'A digital multiplayer Tambola game.',
        tags: ['Flutter', 'Supabase'],
        links: [ProjectLink('SITE', 'https://example.com/housie')],
      ),
      Project(
        name: 'Card Game',
        subtitle: 'ONLINE MULTIPLAYER GAME',
        category: ProjectCategory.games,
        description: 'A turn-based multiplayer card game.',
        tags: ['Flutter', 'Realtime'],
        links: [ProjectLink('GITHUB', 'https://github.com/example/card_game')],
      ),
    ],
    skillGroups: [
      SkillGroup(title: 'CORE DEVELOPMENT', skills: ['Flutter', 'Dart']),
    ],
  );

  @override
  PortfolioProfile getProfile() => testProfile;
}

void main() {
  Future<void> pumpPortfolio(
    WidgetTester tester, {
    Size size = const Size(1280, 900),
    LinkLauncher? linkLauncher,
    PortfolioRepository? repository,
    bool disableAnimations = false,
    double textScaleFactor = 1.0,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    Widget app = MyApp(
      repository: repository ?? const _FakePortfolioRepository(),
      linkLauncher: linkLauncher ?? _FakeLinkLauncher(),
    );
    if (disableAnimations || textScaleFactor != 1.0) {
      app = MediaQuery(
        data: MediaQueryData(
          size: size,
          disableAnimations: disableAnimations,
          textScaler: TextScaler.linear(textScaleFactor),
        ),
        child: app,
      );
    }

    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
  }

  testWidgets('renders real portfolio data on desktop without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MyApp(linkLauncher: _FakeLinkLauncher()));
    await tester.pumpAndSettle();

    expect(
      find.text('Ideas into apps.\nPixels into\nexperiences.'),
      findsOneWidget,
    );
    expect(find.text('Selected work'), findsOneWidget);
    expect(find.text('Experience'), findsWidgets);
    expect(find.text('Tools I build with.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders core sections on desktop without overflow', (
    tester,
  ) async {
    await pumpPortfolio(tester, size: const Size(1280, 900));

    expect(find.text('ALEX RIVERA'), findsOneWidget);
    expect(
      find.text('Ideas into apps.\nPixels into\nexperiences.'),
      findsOneWidget,
    );
    expect(find.text('Selected work'), findsOneWidget);
    expect(find.text('Experience'), findsWidgets);
    expect(find.text('Tools I build with.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('switches to mobile menu cleanly at 800px and 390px widths', (
    tester,
  ) async {
    for (final width in [800.0, 390.0]) {
      await pumpPortfolio(tester, size: Size(width, 844));

      expect(find.byTooltip('Open menu'), findsOneWidget);
      await tester.tap(find.byTooltip('Open menu'));
      await tester.pumpAndSettle();

      expect(find.text('Contact'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Close menu'));
      await tester.pumpAndSettle();
    }
  });

  Future<void> scrollToCenter(WidgetTester tester, Finder finder) async {
    await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
    await tester.pumpAndSettle();
  }

  testWidgets('filters projects by category chip', (tester) async {
    await pumpPortfolio(tester);

    expect(find.text('Podiem'), findsOneWidget);
    expect(find.text('Housie'), findsOneWidget);
    expect(find.text('NutsBite'), findsOneWidget);

    final gamesChip = find.widgetWithText(ChoiceChip, 'Games');
    await scrollToCenter(tester, gamesChip);
    await tester.tap(gamesChip);
    await tester.pumpAndSettle();

    expect(find.text('Housie'), findsOneWidget);
    expect(find.text('Card Game'), findsOneWidget);
    expect(find.text('Podiem'), findsNothing);
    expect(find.text('NutsBite'), findsNothing);
  });

  testWidgets('opens project detail dialog and launches external link', (
    tester,
  ) async {
    final launcher = _FakeLinkLauncher();
    await pumpPortfolio(tester, linkLauncher: launcher);

    final cardTitle = find.text('Card Game');
    await scrollToCenter(tester, cardTitle);
    await tester.tap(cardTitle);
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);

    final githubButton = find.widgetWithText(FilledButton, 'GITHUB');
    await tester.tap(githubButton);
    await tester.pumpAndSettle();

    expect(launcher.openedUrls, ['https://github.com/example/card_game']);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('updates LinearProgressIndicator accurately as page scrolls', (
    tester,
  ) async {
    await pumpPortfolio(tester, size: const Size(1280, 900));

    final indicatorFinder = find.byType(LinearProgressIndicator);
    expect(tester.widget<LinearProgressIndicator>(indicatorFinder).value, 0.0);

    final scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    final maxExtent = scrollable.position.maxScrollExtent;
    expect(maxExtent, greaterThan(0));

    scrollable.position.jumpTo(maxExtent * 0.5);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LinearProgressIndicator>(indicatorFinder).value,
      closeTo(0.5, 0.01),
    );

    scrollable.position.jumpTo(maxExtent);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LinearProgressIndicator>(indicatorFinder).value,
      closeTo(1.0, 0.01),
    );

    scrollable.position.jumpTo(0);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LinearProgressIndicator>(indicatorFinder).value,
      closeTo(0.0, 0.01),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'renders hero two-column layout without overflow at tablet widths',
    (tester) async {
      for (final width in [820.0, 850.0, 920.0]) {
        await pumpPortfolio(tester, size: Size(width, 900));
        expect(tester.takeException(), isNull, reason: 'overflow at $width px');
      }
    },
  );

  testWidgets('auto-closes mobile menu when resized to desktop width', (
    tester,
  ) async {
    await pumpPortfolio(tester, size: const Size(390, 844));
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsOneWidget);

    tester.view.physicalSize = const Size(1280, 900);
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsNothing);

    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders project subtitle and omits empty link area in dialog', (
    tester,
  ) async {
    await pumpPortfolio(tester);

    final cardTitle = find.text('NutsBite');
    await scrollToCenter(tester, cardTitle);
    expect(find.text('GROCERY · E-COMMERCE'), findsOneWidget);

    await tester.tap(cardTitle);
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.text('GROCERY · E-COMMERCE'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(FilledButton),
      ),
      findsNothing,
    );
  });

  testWidgets(
    'shows LinkedIn button and feedback snackbar on failed link launch',
    (tester) async {
      final launcher = _FakeLinkLauncher(result: false);
      await pumpPortfolio(tester, linkLauncher: launcher);

      final linkedinButton = find.widgetWithText(
        OutlinedButton,
        'Connect on LinkedIn',
      );
      await scrollToCenter(tester, linkedinButton);
      await tester.tap(linkedinButton);
      await tester.pumpAndSettle();

      expect(launcher.openedUrls, ['https://www.linkedin.com/in/example/']);
      expect(
        find.text('Could not open the link. Please try again.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'shows email button and feedback snackbar on failed email launch',
    (tester) async {
      final launcher = _FakeLinkLauncher(result: false);
      await pumpPortfolio(tester, linkLauncher: launcher);

      final emailButton = find.widgetWithText(OutlinedButton, 'Send an email');
      await scrollToCenter(tester, emailButton);
      await tester.tap(emailButton);
      await tester.pumpAndSettle();

      expect(launcher.openedEmails, ['hello@example.com']);
      expect(find.text('Could not open your email app.'), findsOneWidget);
    },
  );

  testWidgets('closes mobile menu when Escape key is pressed', (tester) async {
    await pumpPortfolio(tester, size: const Size(390, 844));
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Contact'), findsNothing);
  });

  testWidgets('updates active navigation item semantics while scrolling', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    try {
      await pumpPortfolio(tester, size: const Size(1280, 900));

      final aboutHeading = find.text('Curiosity meets\ncraftsmanship.');
      await Scrollable.ensureVisible(
        tester.element(aboutHeading),
        alignment: 0.05,
      );
      await tester.pumpAndSettle();

      final aboutNavSemantics = tester.getSemantics(
        find.widgetWithText(TextButton, 'About'),
      );
      expect(aboutNavSemantics.flagsCollection.isSelected, Tristate.isTrue);
    } finally {
      handle.dispose();
    }
  });

  testWidgets('renders without overflow at 320px width and 1.5x text scale', (
    tester,
  ) async {
    await pumpPortfolio(
      tester,
      size: const Size(320, 740),
      textScaleFactor: 1.5,
      disableAnimations: true,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('scrolls to top when brand mark or back-to-top FAB is tapped', (
    tester,
  ) async {
    await pumpPortfolio(tester, size: const Size(1280, 900));

    final fabFinder = find.byType(FloatingActionButton);
    final ignoreWidget = tester.widget<IgnorePointer>(
      find.ancestor(of: fabFinder, matching: find.byType(IgnorePointer)).first,
    );
    expect(ignoreWidget.ignoring, isTrue);

    final scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
    await tester.pumpAndSettle();

    final visibleIgnoreWidget = tester.widget<IgnorePointer>(
      find.ancestor(of: fabFinder, matching: find.byType(IgnorePointer)).first,
    );
    expect(visibleIgnoreWidget.ignoring, isFalse);

    await tester.tap(fabFinder);
    await tester.pumpAndSettle();
    expect(scrollable.position.pixels, closeTo(0.0, 1.0));

    scrollable.position.jumpTo(scrollable.position.maxScrollExtent * 0.6);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ALEX RIVERA'));
    await tester.pumpAndSettle();
    expect(scrollable.position.pixels, closeTo(0.0, 1.0));
  });
}
