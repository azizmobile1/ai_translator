import 'package:ai_translater/features/translate/data/models/phrase_model.dart';
import 'package:ai_translater/features/translate/data/source/phrase_storage.dart';
import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';

class PhraseRepositoryImpl implements PhraseRepository {
  final PhraseStorage storage;
  PhraseRepositoryImpl(this.storage);

  @override
  Future<void> savePhrase(Phrase p) async {
    await storage.savePhrase(PhraseModel.fromEntity(p));
  }

  @override
  Future<void> updatePhrase(Phrase p) async {
    await storage.update(PhraseModel.fromEntity(p));
  }

  @override
  Future<List<Phrase>> getAllPhrases() async {
    final models = await storage.getAll();
    return models.map((m) => m.toEntity()).toList();
  }
}
