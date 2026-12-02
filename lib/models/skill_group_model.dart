/// Represents a categorized group of technical skills.
class SkillGroupModel {
  const SkillGroupModel({
    required this.title,
    required this.skills,
  });

  final String title;
  final List<String> skills;
}
