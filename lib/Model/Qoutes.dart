class Quote {
  final String text;
  final String author;
  final String category;

  Quote({
    required this.text,
    required this.author,
    required this.category,
  });

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
      'category': category,
    };
  }

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['text'],
      author: json['author'],
      category: json['category'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Quote &&
        other.text == text &&
        other.author == author &&
        other.category == category;
  }

  @override
  int get hashCode => text.hashCode ^ author.hashCode ^ category.hashCode;
}
