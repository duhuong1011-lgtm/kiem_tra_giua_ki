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
    // --- LOGIC XỬ LÝ ẢNH ---
    String imgUrl = json['thumbnail'] ?? "";
    if (imgUrl.isEmpty || !imgUrl.contains("http")) {
      String desc = json['description'] ?? "";
      RegExp regExp = RegExp(r'src="([^"]+)"');
      Match? match = regExp.firstMatch(desc);
      if (match != null) {
        imgUrl = match.group(1) ?? "";
      }
    }

    // Làm sạch mô tả (xóa hết thẻ HTML thừa)
    String cleanDesc = (json['description'] ?? "")
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();

    return News(
      title: json['title'] ?? '',
      description: cleanDesc,
      content: json['content'] ?? cleanDesc,
      imageUrl: imgUrl.isNotEmpty ? imgUrl : "https://via.placeholder.com/400x250.png?text=No+Image",
      pubDate: json['pubDate'] ?? '',
      link: json['link'] ?? '',
    );
  }
}
