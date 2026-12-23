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

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final PortfolioScrollController _scroll = PortfolioScrollController();
  bool _menuOpen = false;
  bool _metricsUpdateScheduled = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _scheduleMetricsUpdate() {
    if (_metricsUpdateScheduled) return;
    _metricsUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _metricsUpdateScheduled = false;
      if (!mounted) return;
      _scroll.updateFromScrollPosition();
    });
  }

  void _navigateToSection(PortfolioSection section) {
    setState(() => _menuOpen = false);
    _scroll.scrollToSection(context, section);
  }

  void _navigateToKey(GlobalKey key) {
    setState(() => _menuOpen = false);
    _scroll.scrollToKey(context, key);
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final showMobileMenu =
        _menuOpen &&
        MediaQuery.sizeOf(context).width <= AppBreakpoints.navigation;

    return Scaffold(
      floatingActionButton: ValueListenableBuilder<double>(
        valueListenable: _scroll.scrollProgress,
        builder: (_, value, _) => AnimatedScale(
          scale: value > AppSpacing.backToTopThreshold ? 1 : 0,
          duration: AppSpacing.microInteractionDuration,
          child: FloatingActionButton.small(
            tooltip: 'Back to top',
            backgroundColor: AppColors.accent,
            foregroundColor: AppColors.background,
            onPressed: () => _navigateToKey(_scroll.homeKey),
            child: const Icon(Icons.arrow_upward_rounded),
          ),
        ),
      ),
      body: Stack(
        children: [
          const _AmbientGlowBackground(),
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
                  const SizedBox(height: AppSpacing.navHeight),
                  HeroSection(
                    key: _scroll.homeKey,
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
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PortfolioNavBar(
              brandName: profile.name,
              monogram: profile.monogram,
              activeSection: _scroll.activeSection,
              scrollProgress: _scroll.scrollProgress,
              menuOpen: _menuOpen,
              onSectionSelected: _navigateToSection,
              onContactPressed: () => _navigateToKey(_scroll.contactKey),
              onToggleMenu: () => setState(() => _menuOpen = !_menuOpen),
            ),
          ),
          Positioned(
            top: 86,
            left: 18,
            right: 18,
            child: AnimatedSwitcher(
              duration: AppSpacing.menuDuration,
              child: showMobileMenu
                  ? PortfolioMobileMenu(
                      onSectionSelected: _navigateToSection,
                      onContactPressed: () =>
                          _navigateToKey(_scroll.contactKey),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmbientGlowBackground extends StatelessWidget {
  const _AmbientGlowBackground();

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: IgnorePointer(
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
    ),
  );
}
