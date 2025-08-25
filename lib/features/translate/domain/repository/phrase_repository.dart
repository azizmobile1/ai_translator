
import 'package:ai_translater/features/translate/domain/entities/phrase.dart';

abstract class PhraseRepository {
  Future<void> savePhrase(Phrase p);
  Future<void> updatePhrase(Phrase p);
  Future<List<Phrase>> getAllPhrases();
}
