import 'package:material_ui/material_ui.dart';

import 'core/services/link_launcher.dart';
import 'core/theme/app_theme.dart';
import 'features/portfolio/data/static_portfolio_repository.dart';
import 'features/portfolio/domain/repositories/portfolio_repository.dart';
import 'features/portfolio/presentation/pages/portfolio_home_page.dart';

/// Root application widget wiring theme, repository, and services.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({
    this.repository = const StaticPortfolioRepository(),
    this.linkLauncher = const UrlLauncherService(),
    super.key,
  });

  final PortfolioRepository repository;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) {
    final profile = repository.getProfile();

    return MaterialApp(
      title: profile.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: PortfolioHomePage(profile: profile, linkLauncher: linkLauncher),
    );
  }
}
