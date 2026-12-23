import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/services/link_feedback.dart';
import '../../../../core/services/link_launcher.dart';
import '../../../../core/theme/app_colors.dart';

/// Page footer with copyright notice and GitHub link.
class FooterSection extends StatelessWidget {
  const FooterSection({
    required this.name,
    required this.githubUrl,
    required this.linkLauncher,
    super.key,
  });

  final String name;
  final String githubUrl;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.horizontalPagePadding,
      vertical: 24,
    ),
    child: SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              Text(
                '© ${DateTime.now().year} $name. Built with Flutter.',
                style: const TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              TextButton(
                onPressed: () =>
                    openUrlWithFeedback(context, linkLauncher, githubUrl),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  minimumSize: const Size(48, 44),
                ),
                child: const Text(
                  'GITHUB ↗',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
