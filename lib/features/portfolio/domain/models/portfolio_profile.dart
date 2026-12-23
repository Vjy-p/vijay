import 'experience_entry.dart';
import 'hero_models.dart';
import 'project.dart';
import 'skill_group.dart';

/// Aggregate domain model representing all content shown in the portfolio.
class PortfolioProfile {
  const PortfolioProfile({
    required this.appTitle,
    required this.name,
    required this.monogram,
    required this.heroStatus,
    required this.heroTitlePrefix,
    required this.heroTitleHighlight,
    required this.heroSummary,
    required this.heroMetrics,
    required this.heroCodeEntries,
    required this.aboutBio,
    required this.aboutFacts,
    required this.githubUrl,
    required this.linkedinUrl,
    required this.email,
    required this.resumeUrl,
    required this.locationLine,
    required this.experiences,
    required this.projects,
    required this.skillGroups,
  });

  final String appTitle;
  final String name;
  final String monogram;
  final String heroStatus;
  final String heroTitlePrefix;
  final String heroTitleHighlight;
  final String heroSummary;
  final List<HeroMetric> heroMetrics;
  final List<CodeSnippetEntry> heroCodeEntries;
  final String aboutBio;
  final List<ProfileFact> aboutFacts;
  final String githubUrl;
  final String linkedinUrl;
  final String email;
  final String resumeUrl;
  final String locationLine;
  final List<ExperienceEntry> experiences;
  final List<Project> projects;
  final List<SkillGroup> skillGroups;

  bool get hasLinkedin => linkedinUrl.trim().isNotEmpty;
  bool get hasEmail => email.trim().isNotEmpty;
  bool get hasResume => resumeUrl.trim().isNotEmpty;
}
