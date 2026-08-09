class Project {
  final String title;
  final String description;
  final List<String> tags;
  final String? link;
  final String icon; // simple emoji or short code shown in the card

  const Project({
    required this.title,
    required this.description,
    required this.tags,
    this.link,
    this.icon = '💻',
  });
}
