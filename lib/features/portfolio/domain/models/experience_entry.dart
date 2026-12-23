/// Represents a single career role or freelance engagement.
class ExperienceEntry {
  const ExperienceEntry({
    required this.period,
    required this.role,
    required this.company,
    required this.type,
    required this.detail,
  });

  final String period;
  final String role;
  final String company;
  final String type;
  final String detail;
}
