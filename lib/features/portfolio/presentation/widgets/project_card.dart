import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/eyebrow_label.dart';
import '../../../../core/widgets/tag_list.dart';
import '../../domain/models/project.dart';

/// Interactive hoverable card displaying a summary of a [Project].
class ProjectCard extends StatefulWidget {
  const ProjectCard({required this.project, required this.onTap, super.key});

  final Project project;
  final VoidCallback onTap;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return AnimatedSlide(
      offset: Offset(0, _hovered ? -0.015 : 0),
      duration: disableAnimations
          ? Duration.zero
          : AppSpacing.microInteractionDuration,
      child: Material(
        color: AppColors.panel,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          side: BorderSide(
            color: _hovered ? AppColors.accent : AppColors.border,
          ),
        ),
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _hovered = value),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EyebrowLabel(project.subtitle),
                const SizedBox(height: 8),
                Text(
                  project.name,
                  style: AppTextStyles.display(fontSize: 28, letterSpacing: 0),
                ),
                const SizedBox(height: 10),
                Text(
                  project.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 14,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 18),
                TagList(project.tags),
                const SizedBox(height: 18),
                const Text(
                  'View details',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
