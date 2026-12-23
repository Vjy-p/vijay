/// High-level grouping used for filtering portfolio projects.
enum ProjectCategory {
  communityAndLearning('Community & learning'),
  games('Games'),
  businessAndShopping('Business & shopping');

  const ProjectCategory(this.label);

  final String label;
}

/// External link associated with a portfolio [Project].
class ProjectLink {
  const ProjectLink(this.label, this.url);

  final String label;
  final String url;
}

/// Portfolio project entry with summary, metadata, tags, and external links.
class Project {
  const Project({
    required this.name,
    required this.subtitle,
    required this.category,
    required this.description,
    required this.tags,
    required this.links,
  });

  final String name;
  final String subtitle;
  final ProjectCategory category;
  final String description;
  final List<String> tags;
  final List<ProjectLink> links;
}
