import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_spacing.dart';

/// Named page sections linked from the navigation bar and scroll spy.
///
/// Order matches the vertical section order in `PortfolioHomePage`.
enum PortfolioSection {
  about('About'),
  experience('Experience'),
  skills('Skills'),
  projects('Projects');

  const PortfolioSection(this.label);

  final String label;
}

/// Manages scrolling, scroll progress, and active-section tracking for the portfolio page.
class PortfolioScrollController {
  PortfolioScrollController() {
    scrollController.addListener(_handleScroll);
  }

  final ScrollController scrollController = ScrollController();
  final ValueNotifier<PortfolioSection?> activeSection =
      ValueNotifier<PortfolioSection?>(null);
  final ValueNotifier<double> scrollProgress = ValueNotifier<double>(0);

  final GlobalKey contactKey = GlobalKey();
  final Map<PortfolioSection, GlobalKey> sectionKeys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  GlobalKey keyFor(PortfolioSection section) => sectionKeys[section]!;

  void _handleScroll() {
    updateFromScrollPosition();
  }

  /// Recomputes [scrollProgress] and [activeSection] from the current scroll metrics.
  void updateFromScrollPosition() {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;
    final max = position.maxScrollExtent;
    scrollProgress.value = max <= 0
        ? 0
        : (scrollController.offset / max).clamp(0.0, 1.0);

    PortfolioSection? current;
    for (final section in PortfolioSection.values) {
      final box =
          sectionKeys[section]?.currentContext?.findRenderObject()
              as RenderBox?;
      if (box != null &&
          box.localToGlobal(Offset.zero).dy < AppSpacing.scrollSpyTriggerY) {
        current = section;
      }
    }
    activeSection.value = current;
  }

  void scrollToSection(
    BuildContext context,
    PortfolioSection section, {
    double? headerOffset,
  }) {
    scrollToKey(context, keyFor(section), headerOffset: headerOffset);
  }

  void scrollToTop(BuildContext context) {
    _scrollToOffset(context, 0);
  }

  void scrollToKey(
    BuildContext context,
    GlobalKey key, {
    double? headerOffset,
  }) {
    if (!scrollController.hasClients) return;
    final renderObject = key.currentContext?.findRenderObject();
    if (renderObject == null) return;

    final viewport = RenderAbstractViewport.of(renderObject);
    final rawOffset =
        viewport.getOffsetToReveal(renderObject, 0).offset -
        (headerOffset ?? AppSpacing.scrollOffsetCorrection);
    final target = rawOffset.clamp(
      0.0,
      scrollController.position.maxScrollExtent,
    );

    _scrollToOffset(context, target);
  }

  void _scrollToOffset(BuildContext context, double target) {
    if (!scrollController.hasClients) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      scrollController.jumpTo(target);
    } else {
      scrollController.animateTo(
        target,
        duration: AppSpacing.scrollDuration,
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void dispose() {
    scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    activeSection.dispose();
    scrollProgress.dispose();
  }
}
