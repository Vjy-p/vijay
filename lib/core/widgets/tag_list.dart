import 'package:material_ui/material_ui.dart';

import '../constants/app_spacing.dart';
import '../theme/app_colors.dart';

/// Wrapping list of rounded pill tags used on project cards and detail dialogs.
class TagList extends StatelessWidget {
  const TagList(this.tags, {super.key});

  final List<String> tags;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 6,
    runSpacing: 6,
    children: [
      for (final tag in tags)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.panelElevated,
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          ),
          child: Text(
            tag,
            style: const TextStyle(color: AppColors.tagText, fontSize: 12),
          ),
        ),
    ],
  );
}
