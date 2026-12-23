import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vijay/core/services/link_launcher.dart';
import 'package:vijay/main.dart';

class _FakeLinkLauncher implements LinkLauncher {
  final List<String> openedUrls = [];
  final List<String> openedEmails = [];

  @override
  Future<bool> openUrl(String url) async {
    openedUrls.add(url);
    return true;
  }

  @override
  Future<bool> openEmail(String email) async {
    openedEmails.add(email);
    return true;
  }
}

void main() {
  Future<void> pumpPortfolio(
    WidgetTester tester, {
    Size size = const Size(1280, 900),
    LinkLauncher? linkLauncher,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MyApp(linkLauncher: linkLauncher ?? _FakeLinkLauncher()),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders core sections on desktop without overflow', (
    tester,
  ) async {
    await pumpPortfolio(tester, size: const Size(1280, 900));

    expect(find.text('VIJAY PAMU'), findsOneWidget);
    expect(find.text('Ideas into apps.\nPixels into'), findsOneWidget);
    expect(find.text('experiences.'), findsOneWidget);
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

    expect(launcher.openedUrls, ['https://github.com/Vjy-p/card_game']);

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
}
