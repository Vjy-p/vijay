import 'package:material_ui/material_ui.dart';

import 'link_launcher.dart';

/// Launches [url] via [launcher] and shows a snackbar if launching fails.
Future<void> openUrlWithFeedback(
  BuildContext context,
  LinkLauncher launcher,
  String url,
) async {
  final launched = await launcher.openUrl(url);
  if (launched || !context.mounted) return;
  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
    const SnackBar(content: Text('Could not open the link. Please try again.')),
  );
}

/// Launches an email link via [launcher] and shows a snackbar if launching fails.
Future<void> openEmailWithFeedback(
  BuildContext context,
  LinkLauncher launcher,
  String email,
) async {
  final launched = await launcher.openEmail(email);
  if (launched || !context.mounted) return;
  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
    const SnackBar(content: Text('Could not open your email app.')),
  );
}
