import 'package:url_launcher/url_launcher.dart';

/// Abstraction for opening external URLs and email links.
///
/// Inject a fake implementation in tests to verify user navigation actions
/// without triggering platform channels.
abstract interface class LinkLauncher {
  Future<bool> openUrl(String url);

  Future<bool> openEmail(String email);
}

/// Default [LinkLauncher] backed by the `url_launcher` package.
class UrlLauncherService implements LinkLauncher {
  const UrlLauncherService();

  @override
  Future<bool> openUrl(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return false;

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme) return false;

    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }

  @override
  Future<bool> openEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return Future<bool>.value(false);
    return openUrl('mailto:$trimmed');
  }
}
