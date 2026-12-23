import 'package:material_ui/material_ui.dart';

import '../constants/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// Consistent centered page section wrapper with title and optional trailing action.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    required this.title,
    required this.child,
    this.trailing,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.horizontalPagePadding,
      vertical: AppSpacing.sectionVerticalPadding,
    ),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: AppTextStyles.display(
                        fontSize: 42,
                        height: 1.1,
                        letterSpacing: -1.4,
                      ),
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: AppSpacing.sectionTitleGap),
            child,
          ],
        ),
      ),
    ),
  );
}
