class Phrase {
  final String id;
  final String source;
  final String translation;
  final String pronunciation;
  final String explanation;
  final String from;
  final String to;
  final bool isFavorite;
  final DateTime createdAt;

  const Phrase({
    required this.id,
    required this.source,
    required this.translation,
    required this.pronunciation,
    required this.explanation,
    required this.from,
    required this.to,
    required this.isFavorite,
    required this.createdAt,
  });

  Phrase copyWith({bool? isFavorite}) => Phrase(
        id: id,
        source: source,
        translation: translation,
        pronunciation: pronunciation,
        explanation: explanation,
        from: from,
        to: to,
        isFavorite: isFavorite ?? this.isFavorite,
        createdAt: createdAt,
      );

  bool matches(String q) {
    if (q.isEmpty) return true;
    final s = q.toLowerCase();
    return source.toLowerCase().contains(s) ||
        translation.toLowerCase().contains(s) ||
        pronunciation.toLowerCase().contains(s);
  }
}
