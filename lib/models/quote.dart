class Quote {
  final String text;
  final String author;
  final String? html;

  const Quote({required this.text, required this.author, this.html});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: (json['q'] ?? json['text'] ?? '') as String,
      author: (json['a'] ?? json['author'] ?? 'Unknown') as String,
      html: json['h'] as String?,
    );
  }
}
