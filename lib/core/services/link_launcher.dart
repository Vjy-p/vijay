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

  static const Set<String> _allowedSchemes = {'http', 'https', 'mailto'};
  static final RegExp _basicEmailPattern = RegExp(
    r'^[^\s@?#]+@[^\s@?#]+\.[^\s@?#]+$',
  );

  @override
  Future<bool> openUrl(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return false;

    final uri = Uri.tryParse(trimmed);
    if (uri == null) return false;

    final scheme = uri.scheme.toLowerCase();
    if (!_allowedSchemes.contains(scheme)) return false;

    if (scheme == 'http' || scheme == 'https') {
      if (!uri.hasAuthority || uri.host.isEmpty) return false;
    } else if (scheme == 'mailto') {
      if (!_basicEmailPattern.hasMatch(uri.path)) return false;
    }

    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }

  @override
  Future<bool> openEmail(String email) {
    final trimmed = email.trim();
    if (!_basicEmailPattern.hasMatch(trimmed)) return Future<bool>.value(false);
    final uri = Uri(scheme: 'mailto', path: trimmed);
    return openUrl(uri.toString());
  }
}
