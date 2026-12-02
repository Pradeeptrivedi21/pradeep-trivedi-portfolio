/// Represents a professional work experience entry.
class ExperienceModel {
  const ExperienceModel({
    required this.role,
    required this.company,
    required this.location,
    required this.period,
    required this.highlights,
    this.isCurrent = false,
  });

  final String role;
  final String company;
  final String location;
  final String period;
  final List<String> highlights;
  final bool isCurrent;
}

/// Represents an academic degree entry.
class EducationModel {
  const EducationModel({
    required this.degree,
    required this.institution,
    required this.location,
    required this.period,
  });

  final String degree;
  final String institution;
  final String location;
  final String period;
}
