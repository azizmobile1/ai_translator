import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';

class GetPhrases {
  final PhraseRepository repository;
  GetPhrases(this.repository);

  Future<List<Phrase>> call() => repository.getAllPhrases();
}
