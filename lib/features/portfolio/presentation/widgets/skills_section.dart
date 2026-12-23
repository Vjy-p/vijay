import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_container.dart';
import '../../domain/models/skill_group.dart';

/// Responsive grid of categorized technical skill cards.
class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.groups, super.key});

  final List<SkillGroup> groups;

  @override
  Widget build(BuildContext context) => SectionContainer(
    title: 'Tools I build with.',
    child: LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth > AppBreakpoints.gridTwoColumn
            ? (constraints.maxWidth - AppSpacing.gridGap) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: AppSpacing.gridGap,
          runSpacing: AppSpacing.gridGap,
          children: [
            for (final group in groups)
              SizedBox(
                width: width,
                child: _SkillGroupCard(group),
              ),
          ],
        );
      },
    ),
  );
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard(this.group);

  final SkillGroup group;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: AppColors.panel,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          group.title,
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 12,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 9,
          children: [
            for (final skill in group.skills)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.panelElevated,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  skill,
                  style: const TextStyle(
                    color: AppColors.skillText,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}
