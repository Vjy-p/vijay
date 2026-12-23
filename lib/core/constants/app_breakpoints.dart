/// Responsive layout breakpoints used across the portfolio.
abstract final class AppBreakpoints {
  /// Viewport width threshold between mobile navigation menu and desktop nav bar.
  static const double navigation = 920;

  /// Content width threshold between stacked and side-by-side hero layouts.
  static const double heroTwoColumn = 760;

  /// Threshold for two-column grids in Projects and Skills sections.
  static const double gridTwoColumn = 850;

  /// Threshold for two-column layout in the About section.
  static const double aboutTwoColumn = 720;

  /// Threshold for side-by-side layout in Experience items and Contact card.
  static const double splitContent = 700;
}
