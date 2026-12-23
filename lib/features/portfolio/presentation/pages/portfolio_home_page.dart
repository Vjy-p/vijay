import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/services/link_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/portfolio_profile.dart';
import '../controllers/portfolio_scroll_controller.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/portfolio_nav_bar.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

/// Main scrollable portfolio page coordinating sections, navigation, and scroll state.
class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({
    required this.profile,
    required this.linkLauncher,
    super.key,
  });

  final PortfolioProfile profile;
  final LinkLauncher linkLauncher;

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage>
    with WidgetsBindingObserver {
  final PortfolioScrollController _scroll = PortfolioScrollController();
  final GlobalKey _navBarKey = GlobalKey();
  bool _menuOpen = false;
  bool _metricsUpdateScheduled = false;
  double _navHeight = AppSpacing.navHeight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleMetricsUpdate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    if (!mounted) return;
    final view = View.of(context);
    final logicalWidth = view.physicalSize.width / view.devicePixelRatio;
    if (logicalWidth > AppBreakpoints.navigation && _menuOpen) {
      setState(() => _menuOpen = false);
    }
    _scheduleMetricsUpdate();
  }

  void _updateNavHeight() {
    final box = _navBarKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final measured = box.size.height;
    if ((measured - _navHeight).abs() > 0.5) {
      setState(() => _navHeight = measured);
    }
  }

  void _scheduleMetricsUpdate() {
    if (_metricsUpdateScheduled) return;
    _metricsUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _metricsUpdateScheduled = false;
      if (!mounted) return;
      _updateNavHeight();
      _scroll.updateFromScrollPosition();
    });
  }

  void _closeMenu() {
    if (_menuOpen) setState(() => _menuOpen = false);
  }

  void _navigateToSection(PortfolioSection section) {
    setState(() => _menuOpen = false);
    _scroll.scrollToSection(context, section, headerOffset: _navHeight);
  }

  void _scrollToTop() {
    setState(() => _menuOpen = false);
    _scroll.scrollToTop(context);
  }

  void _navigateToKey(GlobalKey key) {
    setState(() => _menuOpen = false);
    _scroll.scrollToKey(context, key, headerOffset: _navHeight);
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isMobileWidth =
        MediaQuery.sizeOf(context).width <= AppBreakpoints.navigation;
    final showMobileMenu = _menuOpen && isMobileWidth;

    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): _closeMenu},
      child: Focus(
        autofocus: true,
        child: Scaffold(
          floatingActionButton: ValueListenableBuilder<double>(
            valueListenable: _scroll.scrollProgress,
            builder: (_, value, _) {
              final visible = value > AppSpacing.backToTopThreshold;
              return IgnorePointer(
                ignoring: !visible,
                child: ExcludeSemantics(
                  excluding: !visible,
                  child: AnimatedScale(
                    scale: visible ? 1 : 0,
                    duration: disableAnimations
                        ? Duration.zero
                        : AppSpacing.microInteractionDuration,
                    child: FloatingActionButton.small(
                      tooltip: 'Back to top',
                      backgroundColor: AppColors.accent,
                      foregroundColor: AppColors.background,
                      onPressed: _scrollToTop,
                      child: const Icon(Icons.arrow_upward_rounded),
                    ),
                  ),
                ),
              );
            },
          ),
          body: Stack(
            children: [
              const Positioned.fill(child: _AmbientGlowBackground()),
              NotificationListener<ScrollMetricsNotification>(
                onNotification: (_) {
                  _scheduleMetricsUpdate();
                  return false;
                },
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  controller: _scroll.scrollController,
                  child: Column(
                    children: [
                      SizedBox(height: _navHeight),
                      HeroSection(
                        profile: profile,
                        onExploreWork: () =>
                            _navigateToSection(PortfolioSection.projects),
                        onContact: () => _navigateToKey(_scroll.contactKey),
                      ),
                      AboutSection(
                        key: _scroll.keyFor(PortfolioSection.about),
                        bio: profile.aboutBio,
                        facts: profile.aboutFacts,
                      ),
                      ExperienceSection(
                        key: _scroll.keyFor(PortfolioSection.experience),
                        experiences: profile.experiences,
                      ),
                      SkillsSection(
                        key: _scroll.keyFor(PortfolioSection.skills),
                        groups: profile.skillGroups,
                      ),
                      ProjectsSection(
                        key: _scroll.keyFor(PortfolioSection.projects),
                        projects: profile.projects,
                        githubUrl: profile.githubUrl,
                        linkLauncher: widget.linkLauncher,
                      ),
                      ContactSection(
                        key: _scroll.contactKey,
                        profile: profile,
                        linkLauncher: widget.linkLauncher,
                      ),
                      FooterSection(
                        name: profile.name,
                        githubUrl: profile.githubUrl,
                        linkLauncher: widget.linkLauncher,
                      ),
                    ],
                  ),
                ),
              ),
              if (showMobileMenu)
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _closeMenu,
                    child: ColoredBox(
                      color: AppColors.background.withValues(alpha: 0.45),
                    ),
                  ),
                ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: PortfolioNavBar(
                  key: _navBarKey,
                  brandName: profile.name,
                  monogram: profile.monogram,
                  activeSection: _scroll.activeSection,
                  scrollProgress: _scroll.scrollProgress,
                  menuOpen: _menuOpen,
                  onBrandTap: _scrollToTop,
                  onSectionSelected: _navigateToSection,
                  onContactPressed: () => _navigateToKey(_scroll.contactKey),
                  onToggleMenu: () => setState(() => _menuOpen = !_menuOpen),
                ),
              ),
              Positioned(
                top: _navHeight + 4,
                left: 18,
                right: 18,
                child: AnimatedSwitcher(
                  duration: disableAnimations
                      ? Duration.zero
                      : AppSpacing.menuDuration,
                  child: showMobileMenu
                      ? SafeArea(
                          top: false,
                          bottom: false,
                          child: PortfolioMobileMenu(
                            activeSection: _scroll.activeSection,
                            onSectionSelected: _navigateToSection,
                            onContactPressed: () =>
                                _navigateToKey(_scroll.contactKey),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmbientGlowBackground extends StatelessWidget {
  const _AmbientGlowBackground();

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0.78, -0.72),
          radius: 1.2,
          colors: [
            AppColors.accent.withValues(alpha: 0.12),
            AppColors.cyan.withValues(alpha: 0.035),
            Colors.transparent,
          ],
        ),
      ),
    ),
  );
}
