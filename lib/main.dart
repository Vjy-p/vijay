import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vijay/core/services/link_launcher.dart';
import 'package:vijay/core/theme/app_theme.dart';
import 'package:vijay/features/portfolio/data/static_portfolio_repository.dart';
import 'package:vijay/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'package:vijay/features/portfolio/presentation/pages/portfolio_home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Trigger preloading for all fonts used across AppTheme and AppTextStyles
  // without blocking app startup if the network is slow or offline.
  GoogleFonts.pendingFonts([
    GoogleFonts.manrope(),
    GoogleFonts.spaceGrotesk(),
    GoogleFonts.spaceMono(),
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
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
