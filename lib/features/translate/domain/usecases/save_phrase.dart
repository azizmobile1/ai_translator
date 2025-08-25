import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';

class SavePhrase {
  final PhraseRepository repository;
  SavePhrase(this.repository);

  Future<void> call(Phrase p) => repository.savePhrase(p);
}
