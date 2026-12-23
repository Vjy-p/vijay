import '../domain/models/portfolio_profile.dart';
import '../domain/repositories/portfolio_repository.dart';
import 'portfolio_data.dart';

/// In-memory [PortfolioRepository] serving static data from [PortfolioData].
class StaticPortfolioRepository implements PortfolioRepository {
  const StaticPortfolioRepository();

  @override
  PortfolioProfile getProfile() => PortfolioData.profile;
}
