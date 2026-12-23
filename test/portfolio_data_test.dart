import 'package:flutter_test/flutter_test.dart';
import 'package:vijay/core/services/link_launcher.dart';
import 'package:vijay/features/portfolio/data/portfolio_data.dart';
import 'package:vijay/features/portfolio/data/static_portfolio_repository.dart';
import 'package:vijay/features/portfolio/domain/models/project.dart';

void main() {
  group('StaticPortfolioRepository', () {
    const repository = StaticPortfolioRepository();

    test('returns expected portfolio profile metadata', () {
      final profile = repository.getProfile();

      expect(profile.name, 'Vijay Pamu');
      expect(profile.githubUrl, 'https://github.com/Vjy-p');
      expect(profile.projects, isNotEmpty);
      expect(profile.experiences, isNotEmpty);
      expect(profile.skillGroups, isNotEmpty);
    });

    test('assigns every project to a valid category', () {
      final profile = repository.getProfile();

      for (final project in profile.projects) {
        expect(ProjectCategory.values, contains(project.category));
        expect(project.name.trim(), isNotEmpty);
        expect(project.description.trim(), isNotEmpty);
        expect(project.tags, isNotEmpty);
      }
    });

    test('computes optional contact link flags accurately', () {
      const profile = PortfolioData.profile;

      expect(profile.hasLinkedin, profile.linkedinUrl.trim().isNotEmpty);
      expect(profile.hasEmail, profile.email.trim().isNotEmpty);
      expect(profile.hasResume, profile.resumeUrl.trim().isNotEmpty);
    });
  });

  group('UrlLauncherService', () {
    const service = UrlLauncherService();

    test('rejects empty and scheme-less URLs', () async {
      expect(await service.openUrl(''), isFalse);
      expect(await service.openUrl('   '), isFalse);
      expect(await service.openUrl('example.com'), isFalse);
    });

    test('rejects empty email addresses', () async {
      expect(await service.openEmail(''), isFalse);
      expect(await service.openEmail('   '), isFalse);
    });
  });
}
