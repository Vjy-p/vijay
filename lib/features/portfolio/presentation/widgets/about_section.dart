import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_container.dart';
import '../../domain/models/hero_models.dart';

/// Bio and quick-facts section.
class AboutSection extends StatelessWidget {
  const AboutSection({required this.bio, required this.facts, super.key});

  final String bio;
  final List<ProfileFact> facts;

  @override
  Widget build(BuildContext context) => SectionContainer(
    title: 'Curiosity meets\ncraftsmanship.',
    child: LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < AppBreakpoints.aboutTwoColumn;
        final bioWidget = Text(
          bio,
          style: const TextStyle(
            color: AppColors.muted,
            height: 1.95,
            fontSize: 14,
          ),
        );
        final factsWidget = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [for (final fact in facts) _FactItem(fact)],
        );

        if (narrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [bioWidget, const SizedBox(height: 30), factsWidget],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: bioWidget),
            const SizedBox(width: 70),
            Expanded(flex: 4, child: factsWidget),
          ],
        );
      },
    ),
  );
}

class _FactItem extends StatelessWidget {
  const _FactItem(this.fact);

  final ProfileFact fact;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fact.label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 12,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          fact.value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
