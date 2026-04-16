class News {
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String pubDate;
  final String link;
  bool isFavorite;

  News({
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.pubDate,
    required this.link,
    this.isFavorite = false,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    String cleanDescription = (json['description'] ?? '')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();

    return News(
      title: json['title'] ?? '',
      description: cleanDescription,
      content: json['content'] ?? cleanDescription,
      imageUrl: json['thumbnail'] ?? 'https://via.placeholder.com/400x250.png?text=Dantri',
      pubDate: json['pubDate'] ?? '',
      link: json['link'] ?? '',
    );
  }
}