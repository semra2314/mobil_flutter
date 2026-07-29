class Proverb {
  final int id;
  final String type; // "Atasözü" or "Deyim"
  final String title;
  final String meaning;
  final String exampleSentence;
  final List<String> themeTags;
  final DateTime createdAt;

  Proverb({
    required this.id,
    required this.type,
    required this.title,
    required this.meaning,
    required this.exampleSentence,
    required this.themeTags,
    required this.createdAt,
  });

  factory Proverb.fromJson(Map<String, dynamic> json) {
    return Proverb(
      id: json['id'] as int,
      type: json['type'] as String,
      title: json['title'] as String,
      meaning: json['meaning'] as String,
      exampleSentence: json['example_sentence'] as String,
      themeTags: List<String>.from(json['theme_tags'] as List),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'meaning': meaning,
      'example_sentence': exampleSentence,
      'theme_tags': themeTags,
      'created_at': createdAt.toIso8601String(),
    };
  }

  Proverb copyWith({
    int? id,
    String? type,
    String? title,
    String? meaning,
    String? exampleSentence,
    List<String>? themeTags,
    DateTime? createdAt,
  }) {
    return Proverb(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      meaning: meaning ?? this.meaning,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      themeTags: themeTags ?? this.themeTags,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}