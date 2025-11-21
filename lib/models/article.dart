class Article {
  final String title;
  final String? description;
  final String? imageUrl;
  final String? link;
  final String? pubDate;
  final String? sourceId;

  Article({
    required this.title,
    this.description,
    this.imageUrl,
    this.link,
    this.pubDate,
    this.sourceId,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Без заголовка',
      description: json['description'],
      imageUrl: json['imageUrl'],
      link: json['link'],
      pubDate: json['pubDate'],
      sourceId: json['sourceId'],
    );
  }  
}
