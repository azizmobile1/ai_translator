import 'package:ai_translater/features/translate/data/models/phrase_model.dart';

abstract class PhraseStorage {
  Future<void> savePhrase(PhraseModel p);
  Future<void> update(PhraseModel p);
  Future<List<PhraseModel>> getAll();
}

class InMemoryPhraseStorage implements PhraseStorage {
  final List<PhraseModel> _items = [];

  @override
  Future<void> savePhrase(PhraseModel p) async {
    _items.add(p);
  }

  @override
  Future<void> update(PhraseModel p) async {
    final index = _items.indexWhere((e) => e.id == p.id);
    if (index != -1) {
      _items[index] = p;
    }
  }

  @override
  Future<List<PhraseModel>> getAll() async {
    return List.unmodifiable(_items);
  }
}
