import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

/// Uppercase accent eyebrow label used above headings.
class EyebrowLabel extends StatelessWidget {
  const EyebrowLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppTextStyles.eyebrow);
}
