import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../domain/models/hero_models.dart';
import '../../domain/models/portfolio_profile.dart';

/// Above-the-fold hero section with headline, summary, actions, metrics, and code card.
class HeroSection extends StatelessWidget {
  const HeroSection({
    required this.profile,
    required this.onExploreWork,
    required this.onContact,
    super.key,
  });

  final PortfolioProfile profile;
  final VoidCallback onExploreWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.horizontalPagePadding,
            92,
            AppSpacing.horizontalPagePadding,
            118,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact =
                  constraints.maxWidth < AppBreakpoints.heroTwoColumn;
              final intro = _HeroIntro(
                profile: profile,
                compact: compact,
                onExploreWork: onExploreWork,
                onContact: onContact,
              );
              final visual = _HeroCodeCard(entries: profile.heroCodeEntries);

              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [intro, const SizedBox(height: 54), visual],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 6, child: intro),
                  const SizedBox(width: 42),
                  Expanded(flex: 4, child: visual),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
}

class _HeroIntro extends StatelessWidget {
  const _HeroIntro({
    required this.profile,
    required this.compact,
    required this.onExploreWork,
    required this.onContact,
  });

  final PortfolioProfile profile;
  final bool compact;
  final VoidCallback onExploreWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final headlineSize = compact ? 48.0 : 72.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                profile.heroStatus,
                style: const TextStyle(
                  color: AppColors.accent,
                  fontSize: 12,
                  letterSpacing: 1.7,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: '${profile.heroTitlePrefix}\n'),
                TextSpan(
                  text: profile.heroTitleHighlight,
                  style: const TextStyle(color: AppColors.accent),
                ),
              ],
            ),
            style: AppTextStyles.display(fontSize: headlineSize),
          ),
        ),
        const SizedBox(height: 25),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 570),
          child: Text(
            profile.heroSummary,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 16,
              height: 1.9,
            ),
          ),
        ),
        const SizedBox(height: 34),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PrimaryButton(
              label: 'Explore my work',
              icon: Icons.arrow_downward_rounded,
              onPressed: onExploreWork,
            ),
            SecondaryButton(label: 'Get in touch', onPressed: onContact),
          ],
        ),
        const SizedBox(height: 54),
        Wrap(
          spacing: 28,
          runSpacing: 18,
          children: [
            for (final metric in profile.heroMetrics) _MetricItem(metric),
          ],
        ),
      ],
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem(this.metric);

  final HeroMetric metric;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        metric.value,
        style: AppTextStyles.display(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 0,
        ),
      ),
      const SizedBox(height: 5),
      Text(
        metric.label,
        style: const TextStyle(
          color: AppColors.muted,
          fontSize: 12,
          letterSpacing: 1.3,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );
}

class _HeroCodeCard extends StatelessWidget {
  const _HeroCodeCard({required this.entries});

  final List<CodeSnippetEntry> entries;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.heroGradientStart,
          AppColors.heroGradientMiddle,
          AppColors.heroGradientEnd,
        ],
      ),
      borderRadius: BorderRadius.circular(AppSpacing.radiusHero),
      border: Border.all(color: AppColors.accent.withValues(alpha: 0.25)),
      boxShadow: [
        BoxShadow(
          color: AppColors.accent.withValues(alpha: 0.12),
          blurRadius: 90,
          spreadRadius: 6,
        ),
      ],
    ),
    child: Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          child: ExcludeSemantics(
            child: Icon(
              Icons.blur_on_rounded,
              size: 70,
              color: AppColors.accent.withValues(alpha: 0.13),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const ExcludeSemantics(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _WindowDot(color: AppColors.windowClose),
                      SizedBox(width: 6),
                      _WindowDot(color: AppColors.windowMinimize),
                      SizedBox(width: 6),
                      _WindowDot(color: AppColors.cyan),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'FLUTTER / DART',
                    textAlign: TextAlign.right,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.mono(letterSpacing: 1.2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            ExcludeSemantics(
              child: Text(
                'const creativeDeveloper = {',
                style: AppTextStyles.mono(color: AppColors.cyan),
              ),
            ),
            const SizedBox(height: 13),
            for (final entry in entries) _CodeLine(entry),
            const SizedBox(height: 13),
            ExcludeSemantics(child: Text('};', style: AppTextStyles.mono())),
            const SizedBox(height: 28),
            Container(height: 1, color: AppColors.border),
            const SizedBox(height: 17),
            Row(
              children: [
                const ExcludeSemantics(
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: 16,
                    color: AppColors.coral,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Ready to build what’s next',
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.mono(color: AppColors.textPrimary),
                  ),
                ),
                const SizedBox(width: 8),
                const ExcludeSemantics(
                  child: Icon(
                    Icons.north_east_rounded,
                    size: 15,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}

class _CodeLine extends StatelessWidget {
  const _CodeLine(this.entry);

  final CodeSnippetEntry entry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 18, top: 8),
    child: Row(
      children: [
        Text(
          "'${entry.key}'",
          style: AppTextStyles.mono(fontSize: 12, color: AppColors.accent),
        ),
        Text(': ', style: AppTextStyles.mono(fontSize: 12)),
        Flexible(
          child: Text(
            "'${entry.value}',",
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.mono(fontSize: 12, color: AppColors.codeValue),
          ),
        ),
      ],
    ),
  );
}

class _WindowDot extends StatelessWidget {
  const _WindowDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
