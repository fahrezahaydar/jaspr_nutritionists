class BlogData {
  final String slug;
  final String title;
  final String subtitle;
  final String category;
  final String image;
  final String author;
  final String date;
  final String readTime;
  final String publishedAt;
  final List<BlogSection> sections;

  BlogData({
    required this.slug,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.image,
    required this.author,
    required this.date,
    required this.readTime,
    required this.publishedAt,
    required this.sections,
  });

  factory BlogData.fromMap(
    Map<String, dynamic> data, {
    List<BlogSection> sections = const [],
  }) {
    return BlogData(
      slug: data["slug"] ?? "",
      title: data["title"] ?? "",
      subtitle: data["subtitle"] ?? "",
      category: data["category"] ?? "",
      image: "images/png/${data["image"]}.webp",
      author: data["author"] ?? "Nutritionist Editorial Team",
      date: data["date"] ?? "2026",
      readTime: data["readTime"] ?? "6 min read",
      publishedAt: data["publishedAt"] ?? "2026-01-01",
      sections: sections,
    );
  }
}

class BlogSection {
  final String heading;
  final List<String> paragraphs;
  final List<String> bullets;

  BlogSection({
    required this.heading,
    required this.paragraphs,
    required this.bullets,
  });

  factory BlogSection.fromMap(Map<String, dynamic> map) {
    return BlogSection(
      heading: map["heading"] ?? "",
      paragraphs: (map["paragraphs"] as List?)?.cast<String>() ?? const [],
      bullets: (map["bullets"] as List?)?.cast<String>() ?? const [],
    );
  }
}
