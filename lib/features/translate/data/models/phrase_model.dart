import 'package:ai_translater/features/translate/domain/entities/phrase.dart';

class PhraseModel {
  final String id;
  final String source;
  final String translation;
  final String pronunciation;
  final String explanation;
  final String from;
  final String to;
  final bool isFavorite;
  final DateTime createdAt;

  PhraseModel({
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

  factory PhraseModel.fromEntity(Phrase entity) => PhraseModel(
    id: entity.id,
    source: entity.source,
    translation: entity.translation,
    pronunciation: entity.pronunciation,
    explanation: entity.explanation,
    from: entity.from,
    to: entity.to,
    isFavorite: entity.isFavorite,
    createdAt: entity.createdAt,
  );

  Phrase toEntity() => Phrase(
    id: id,
    source: source,
    translation: translation,
    pronunciation: pronunciation,
    explanation: explanation,
    from: from,
    to: to,
    isFavorite: isFavorite,
    createdAt: createdAt,
  );

  factory PhraseModel.fromJson(Map<String, dynamic> json) => PhraseModel(
    id: json['id'] as String,
    source: json['source'] as String,
    translation: json['translation'] as String,
    pronunciation: json['pronunciation'] as String? ?? '',
    explanation: json['explanation'] as String? ?? '',
    from: json['from'] as String,
    to: json['to'] as String,
    isFavorite: json['isFavorite'] as bool? ?? false,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'source': source,
    'translation': translation,
    'pronunciation': pronunciation,
    'explanation': explanation,
    'from': from,
    'to': to,
    'isFavorite': isFavorite,
    'createdAt': createdAt.toIso8601String(),
  };
}
