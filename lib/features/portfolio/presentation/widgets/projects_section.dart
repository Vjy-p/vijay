import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/services/link_feedback.dart';
import '../../../../core/services/link_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_container.dart';
import '../../domain/models/project.dart';
import 'project_card.dart';
import 'project_detail_dialog.dart';

/// Filterable showcase grid of featured portfolio projects.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({
    required this.projects,
    required this.githubUrl,
    required this.linkLauncher,
    super.key,
  });

  final List<Project> projects;
  final String githubUrl;
  final LinkLauncher linkLauncher;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory? _selectedCategory;

  List<Project> get _visibleProjects {
    final category = _selectedCategory;
    if (category == null) return widget.projects;
    return widget.projects
        .where((project) => project.category == category)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final projects = _visibleProjects;

    return SectionContainer(
      title: 'Selected work',
      trailing: TextButton.icon(
        onPressed: () =>
            openUrlWithFeedback(context, widget.linkLauncher, widget.githubUrl),
        icon: const Icon(Icons.arrow_outward_rounded, size: 16),
        label: const Text('GitHub'),
        style: TextButton.styleFrom(foregroundColor: AppColors.accent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: 'All',
                selected: _selectedCategory == null,
                onSelected: () => setState(() => _selectedCategory = null),
              ),
              for (final category in ProjectCategory.values)
                _FilterChip(
                  label: category.label,
                  selected: _selectedCategory == category,
                  onSelected: () =>
                      setState(() => _selectedCategory = category),
                ),
            ],
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth > AppBreakpoints.gridTwoColumn
                  ? (constraints.maxWidth - AppSpacing.gridGap) / 2
                  : constraints.maxWidth;

              return AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : AppSpacing.filterDuration,
                child: SizedBox(
                  key: ValueKey(_selectedCategory),
                  width: constraints.maxWidth,
                  child: Wrap(
                    spacing: AppSpacing.gridGap,
                    runSpacing: AppSpacing.gridGap,
                    children: [
                      for (final project in projects)
                        SizedBox(
                          width: width,
                          child: ProjectCard(
                            project: project,
                            onTap: () => showProjectDetailDialog(
                              context,
                              project: project,
                              linkLauncher: widget.linkLauncher,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: selected,
    showCheckmark: false,
    selectedColor: AppColors.accent,
    labelStyle: TextStyle(
      color: selected ? AppColors.background : AppColors.textPrimary,
      fontWeight: FontWeight.w600,
    ),
    shape: const StadiumBorder(side: BorderSide(color: AppColors.border)),
    onSelected: (_) => onSelected(),
  );
}
