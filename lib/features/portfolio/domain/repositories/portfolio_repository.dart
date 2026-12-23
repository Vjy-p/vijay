import '../models/portfolio_profile.dart';

/// Contract for supplying portfolio content to the presentation layer.
abstract interface class PortfolioRepository {
  PortfolioProfile getProfile();
}
