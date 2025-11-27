class Item {
  final int id;
  final String title;
  final String imageUrl;
  final String summary;
  final String url;
  final String publishedAt;

  Item({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.summary,
    required this.url,
    required this.publishedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      imageUrl: json['image_url'] ?? "",
      summary: json['summary'] ?? "",
      url: json['url'] ?? "",
      publishedAt: json['published_at'] ?? "",
    );
  }
}
