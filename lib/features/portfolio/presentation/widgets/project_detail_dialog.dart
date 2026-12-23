import 'package:material_ui/material_ui.dart';

import '../../../../core/services/link_feedback.dart';
import '../../../../core/services/link_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/eyebrow_label.dart';
import '../../../../core/widgets/tag_list.dart';
import '../../domain/models/project.dart';

/// Opens a modal dialog showing full details and external links for [project].
Future<void> showProjectDetailDialog(
  BuildContext context, {
  required Project project,
  required LinkLauncher linkLauncher,
}) => showDialog<void>(
  context: context,
  builder: (_) =>
      ProjectDetailDialog(project: project, linkLauncher: linkLauncher),
);

/// Modal dialog presenting a project's full description, tags, and links.
class ProjectDetailDialog extends StatelessWidget {
  const ProjectDetailDialog({
    required this.project,
    required this.linkLauncher,
    super.key,
  });

  final Project project;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: AppColors.panel,
    insetPadding: const EdgeInsets.all(18),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: const BorderSide(color: AppColors.border),
    ),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 580),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EyebrowLabel(project.subtitle),
                      const SizedBox(height: 8),
                      Semantics(
                        header: true,
                        child: Text(
                          project.name,
                          style: AppTextStyles.display(
                            fontSize: 30,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Close',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              project.description,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 15,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 20),
            TagList(project.tags),
            if (project.links.isNotEmpty) ...[
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final link in project.links)
                    FilledButton.tonalIcon(
                      onPressed: () =>
                          openUrlWithFeedback(context, linkLauncher, link.url),
                      icon: const Icon(Icons.arrow_outward_rounded, size: 16),
                      label: Text(link.label),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
