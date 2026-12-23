import 'package:flutter_test/flutter_test.dart';
import 'package:vijay/core/services/link_launcher.dart';
import 'package:vijay/features/portfolio/data/portfolio_data.dart';
import 'package:vijay/features/portfolio/data/static_portfolio_repository.dart';
import 'package:vijay/features/portfolio/domain/models/project.dart';

void main() {
  group('StaticPortfolioRepository', () {
    const repository = StaticPortfolioRepository();

    test('returns non-empty portfolio profile metadata and valid links', () {
      final profile = repository.getProfile();

      expect(profile.name.trim(), isNotEmpty);
      expect(Uri.tryParse(profile.githubUrl)?.host, isNotEmpty);
      expect(profile.projects, isNotEmpty);
      expect(profile.experiences, isNotEmpty);
      expect(profile.skillGroups, isNotEmpty);
    });

    test('assigns every project to a valid category with valid link URLs', () {
      final profile = repository.getProfile();

      for (final project in profile.projects) {
        expect(ProjectCategory.values, contains(project.category));
        expect(project.name.trim(), isNotEmpty);
        expect(project.description.trim(), isNotEmpty);
        expect(project.tags, isNotEmpty);
        for (final link in project.links) {
          final uri = Uri.tryParse(link.url);
          expect(uri, isNotNull);
          expect(['http', 'https'], contains(uri!.scheme));
          expect(uri.host, isNotEmpty);
        }
      }
    });

    test('computes optional contact link flags accurately', () {
      const profile = PortfolioData.profile;

      expect(profile.hasLinkedin, profile.linkedinUrl.trim().isNotEmpty);
      expect(profile.hasEmail, profile.email.trim().isNotEmpty);
      expect(profile.hasResume, profile.resumeUrl.trim().isNotEmpty);
    });

    test('keeps featured project hero metric aligned with project count', () {
      const profile = PortfolioData.profile;
      final metric = profile.heroMetrics.firstWhere(
        (item) => item.label == 'FEATURED PROJECTS',
      );

      expect(metric.value, profile.projects.length.toString());
    });
  });

  group('UrlLauncherService', () {
    const service = UrlLauncherService();

    test('rejects empty, scheme-less, and disallowed URL schemes', () async {
      expect(await service.openUrl(''), isFalse);
      expect(await service.openUrl('   '), isFalse);
      expect(await service.openUrl('example.com'), isFalse);
      expect(await service.openUrl('javascript:alert(1)'), isFalse);
      expect(await service.openUrl('file:///etc/passwd'), isFalse);
      expect(await service.openUrl('ftp://example.com'), isFalse);
      expect(await service.openUrl('https:'), isFalse);
      expect(await service.openUrl('http:///path'), isFalse);
      expect(await service.openUrl('mailto:not-an-email'), isFalse);
    });

    test('rejects empty and malformed email addresses', () async {
      expect(await service.openEmail(''), isFalse);
      expect(await service.openEmail('   '), isFalse);
      expect(await service.openEmail('not-an-email'), isFalse);
      expect(await service.openEmail('a b@example.com'), isFalse);
      expect(await service.openEmail('user@example.com?subject=hi'), isFalse);
    });
  });
}
