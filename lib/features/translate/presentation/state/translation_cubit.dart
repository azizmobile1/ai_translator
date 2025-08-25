import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';
import 'package:ai_translater/features/translate/domain/usecases/get_phrases.dart';
import 'package:ai_translater/features/translate/domain/usecases/save_phrase.dart';
import 'package:ai_translater/features/translate/domain/usecases/translate_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'translation_state.dart';

class TranslationCubit extends Cubit<TranslationState> {
  final TranslateText translateText;
  final SavePhrase savePhrase;
  final GetPhrases getPhrases;

  String from = 'English';
  String to = 'Spanish';

  TranslationCubit({
    required this.translateText,
    required this.savePhrase,
    required this.getPhrases,
  }) : super(TranslationInitial());

  Future<void> translate(String text) async {
    if (text.trim().isEmpty) return;
    emit(TranslationLoading());
    try {
      final result = await translateText(text, from: from, to: to);
      emit(TranslationSuccess(result));
    } catch (e) {
      emit(TranslationFailure(e.toString()));
    }
  }

  Future<void> saveCurrentAsPhrase(String source, TranslationResult result, {bool favorite = true}) async {
    final phrase = Phrase(
      id: UniqueKey().toString(),
      source: source,
      translation: result.translation,
      pronunciation: result.pronunciation,
      explanation: result.explanation,
      from: from,
      to: to,
      isFavorite: favorite,
      createdAt: DateTime.now(),
    );
    await savePhrase(phrase);
  }

  Future<List<Phrase>> loadSavedPhrases() {
    return getPhrases();
  }

  void swapLanguages() {
    final tmp = from;
    from = to;
    to = tmp;
    emit(TranslationInitial());
  }

  void setFrom(String f) {
    from = f;
    emit(TranslationInitial());
  }

  void setTo(String t) {
    to = t;
    emit(TranslationInitial());
  }
}
