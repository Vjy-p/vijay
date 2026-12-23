/// Shared layout spacing, sizing, border radius, and animation constants.
abstract final class AppSpacing {
  static const double maxContentWidth = 1180;
  static const double horizontalPagePadding = 28;
  static const double sectionVerticalPadding = 82;
  static const double sectionTitleGap = 38;
  static const double gridGap = 18;

  static const double navHeight = 82;
  static const double scrollOffsetCorrection = 76;
  static const double scrollSpyTriggerY = 200;
  static const double backToTopThreshold = 0.15;

  static const double radiusSm = 8;
  static const double radiusMd = 10;
  static const double radiusLg = 18;
  static const double radiusXl = 22;
  static const double radius2xl = 26;
  static const double radiusHero = 28;
  static const double radiusPill = 20;

  static const Duration scrollDuration = Duration(milliseconds: 700);
  static const Duration filterDuration = Duration(milliseconds: 300);
  static const Duration menuDuration = Duration(milliseconds: 220);
  static const Duration microInteractionDuration = Duration(milliseconds: 200);
}
