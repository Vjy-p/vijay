import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../controllers/portfolio_scroll_controller.dart';

/// Sticky blurred navigation bar with scroll progress indicator and responsive mobile menu.
class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({
    required this.brandName,
    required this.monogram,
    required this.activeSection,
    required this.scrollProgress,
    required this.menuOpen,
    required this.onSectionSelected,
    required this.onContactPressed,
    required this.onToggleMenu,
    super.key,
  });

  final String brandName;
  final String monogram;
  final ValueNotifier<PortfolioSection?> activeSection;
  final ValueNotifier<double> scrollProgress;
  final bool menuOpen;
  final ValueChanged<PortfolioSection> onSectionSelected;
  final VoidCallback onContactPressed;
  final VoidCallback onToggleMenu;

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width > AppBreakpoints.navigation;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: ColoredBox(
          color: AppColors.background.withValues(alpha: 0.72),
          child: Column(
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSpacing.maxContentWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.horizontalPagePadding,
                      vertical: 18,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: _BrandMark(
                              monogram: monogram,
                              brandName: brandName,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        if (!isWide)
                          IconButton(
                            tooltip: menuOpen ? 'Close menu' : 'Open menu',
                            onPressed: onToggleMenu,
                            icon: Icon(
                              menuOpen
                                  ? Icons.close_rounded
                                  : Icons.menu_rounded,
                              color: AppColors.textPrimary,
                            ),
                          )
                        else
                          ValueListenableBuilder<PortfolioSection?>(
                            valueListenable: activeSection,
                            builder: (_, active, _) => Row(
                              children: [
                                for (final section in PortfolioSection.values)
                                  _NavLink(
                                    label: section.label,
                                    selected: section == active,
                                    onTap: () => onSectionSelected(section),
                                  ),
                                const SizedBox(width: 16),
                                SecondaryButton(
                                  label: 'Let’s talk',
                                  onPressed: onContactPressed,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              ValueListenableBuilder<double>(
                valueListenable: scrollProgress,
                builder: (_, value, _) => LinearProgressIndicator(
                  value: value,
                  minHeight: 2,
                  color: AppColors.accent,
                  backgroundColor: AppColors.border.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Collapsible mobile navigation menu rendered below the sticky header.
class PortfolioMobileMenu extends StatelessWidget {
  const PortfolioMobileMenu({
    required this.onSectionSelected,
    required this.onContactPressed,
    super.key,
  });

  final ValueChanged<PortfolioSection> onSectionSelected;
  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.panelElevated,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      side: const BorderSide(color: AppColors.border),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final section in PortfolioSection.values)
            _MobileMenuItem(
              label: section.label,
              onTap: () => onSectionSelected(section),
            ),
          _MobileMenuItem(label: 'Contact', onTap: onContactPressed),
        ],
      ),
    ),
  );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.monogram, required this.brandName});

  final String monogram;
  final String brandName;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(11),
        ),
        alignment: Alignment.center,
        child: Text(
          monogram,
          style: AppTextStyles.display(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
            color: AppColors.background,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Flexible(
        child: Text(
          brandName.toUpperCase(),
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.display(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.1,
          ),
        ),
      ),
    ],
  );
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      foregroundColor: selected ? AppColors.textPrimary : AppColors.muted,
      backgroundColor: selected ? AppColors.panelElevated : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    ),
    child: Text(
      label,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    ),
  );
}

class _MobileMenuItem extends StatelessWidget {
  const _MobileMenuItem({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      alignment: Alignment.centerLeft,
      foregroundColor: AppColors.textPrimary,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(label),
    ),
  );
}
