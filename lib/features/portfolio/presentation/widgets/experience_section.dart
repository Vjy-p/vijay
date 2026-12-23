import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_container.dart';
import '../../domain/models/experience_entry.dart';

/// Career experience timeline section.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({required this.experiences, super.key});

  final List<ExperienceEntry> experiences;

  @override
  Widget build(BuildContext context) => SectionContainer(
    title: 'Experience',
    child: Column(
      children: [for (final entry in experiences) _ExperienceTile(entry)],
    ),
  );
}

class _ExperienceTile extends StatelessWidget {
  const _ExperienceTile(this.entry);

  final ExperienceEntry entry;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 25),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColors.border)),
    ),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < AppBreakpoints.splitContent;
        final periodWidget = SizedBox(
          width: narrow ? double.infinity : 190,
          child: Text(
            entry.period,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 12,
              letterSpacing: 1.1,
              fontWeight: FontWeight.w800,
            ),
          ),
        );
        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  entry.role,
                  style: AppTextStyles.display(
                    fontSize: 21,
                    letterSpacing: 0,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.panelElevated,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    entry.type,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              entry.company,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(entry.detail, style: AppTextStyles.bodyMuted),
          ],
        );

        if (narrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [periodWidget, const SizedBox(height: 13), content],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            periodWidget,
            const SizedBox(width: 25),
            Expanded(child: content),
          ],
        );
      },
    ),
  );
}
