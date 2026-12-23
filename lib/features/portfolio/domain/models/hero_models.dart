/// Short key-value metric displayed in the hero section.
class HeroMetric {
  const HeroMetric({required this.value, required this.label});

  final String value;
  final String label;
}

/// Key-value fact displayed beside the bio in the about section.
class ProfileFact {
  const ProfileFact({required this.label, required this.value});

  final String label;
  final String value;
}

/// Line entry rendered inside the hero code-card visual.
class CodeSnippetEntry {
  const CodeSnippetEntry({required this.key, required this.value});

  final String key;
  final String value;
}
