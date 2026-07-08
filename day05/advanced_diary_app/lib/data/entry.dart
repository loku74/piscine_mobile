enum Feeling { happy, neutral, sad }

extension FeelingX on Feeling {
  String get emoji => switch (this) {
    Feeling.happy => '😄',
    Feeling.neutral => '😐',
    Feeling.sad => '😢',
  };
}

class Entry {
  final int id;
  final String title;
  final String content;
  final DateTime createdAt;
  final Feeling feeling;

  Entry({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.feeling,
  });

  factory Entry.fromJson(Map<String, dynamic> json) {
    return Entry(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String? ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
      feeling: Feeling.values.firstWhere(
        (f) => f.name == json['feeling'],
        orElse: () => Feeling.neutral,
      ),
    );
  }
}
