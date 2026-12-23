import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/services/link_feedback.dart';
import '../../../../core/services/link_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/eyebrow_label.dart';
import '../../domain/models/portfolio_profile.dart';

/// Contact call-to-action card with conditionally rendered public profile links.
class ContactSection extends StatelessWidget {
  const ContactSection({
    required this.profile,
    required this.linkLauncher,
    super.key,
  });

  final PortfolioProfile profile;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) {
    final isVeryNarrow = MediaQuery.sizeOf(context).width < 460;
    final horizontalPadding = isVeryNarrow
        ? 16.0
        : AppSpacing.horizontalPagePadding;
    final cardPadding = isVeryNarrow ? 22.0 : 36.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 90,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Container(
            padding: EdgeInsets.all(cardPadding),
            decoration: BoxDecoration(
              color: AppColors.panelElevated,
              borderRadius: BorderRadius.circular(AppSpacing.radius2xl),
              border: Border.all(color: AppColors.border),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final narrow =
                    constraints.maxWidth < AppBreakpoints.splitContent;
                final heading = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowLabel('HAVE A ROLE OR PROJECT IN MIND?'),
                    const SizedBox(height: 16),
                    Semantics(
                      header: true,
                      child: Text(
                        'Have a bold idea?\nLet’s make it real.',
                        style: AppTextStyles.display(
                          fontSize: isVeryNarrow ? 32 : (narrow ? 38 : 54),
                          height: 1.06,
                          letterSpacing: isVeryNarrow ? -1.1 : -1.7,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'I’m open to full-time Flutter opportunities and product-focused collaborations.',
                      style: TextStyle(color: AppColors.muted, height: 1.8),
                    ),
                  ],
                );
                final actions = _ContactActions(
                  profile: profile,
                  linkLauncher: linkLauncher,
                );

                if (narrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [heading, const SizedBox(height: 30), actions],
                  );
                }
                return Row(
                  children: [
                    Expanded(flex: 6, child: heading),
                    const SizedBox(width: 40),
                    Expanded(flex: 4, child: actions),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactActions extends StatelessWidget {
  const _ContactActions({required this.profile, required this.linkLauncher});

  final PortfolioProfile profile;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      PrimaryButton(
        label: 'View GitHub profile',
        icon: Icons.arrow_outward_rounded,
        onPressed: () =>
            openUrlWithFeedback(context, linkLauncher, profile.githubUrl),
      ),
      if (profile.hasLinkedin) ...[
        const SizedBox(height: 12),
        SecondaryButton(
          label: 'Connect on LinkedIn',
          onPressed: () =>
              openUrlWithFeedback(context, linkLauncher, profile.linkedinUrl),
        ),
      ],
      if (profile.hasEmail) ...[
        const SizedBox(height: 12),
        SecondaryButton(
          label: 'Send an email',
          onPressed: () =>
              openEmailWithFeedback(context, linkLauncher, profile.email),
        ),
      ],
      if (profile.hasResume) ...[
        const SizedBox(height: 12),
        SecondaryButton(
          label: 'View resume',
          onPressed: () =>
              openUrlWithFeedback(context, linkLauncher, profile.resumeUrl),
        ),
      ],
      const SizedBox(height: 18),
      Text(
        profile.locationLine,
        style: const TextStyle(
          color: AppColors.muted,
          fontSize: 12,
          height: 1.7,
        ),
      ),
    ],
  );
}
