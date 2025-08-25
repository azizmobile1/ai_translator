import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';

abstract class TranslationService {
  Future<TranslationResult> translateWithExplain(
    String text, {
    required String from,
    required String to,
  });
}

class MockTranslationService implements TranslationService {
  @override
  Future<TranslationResult> translateWithExplain(
    String text, {
    required String from,
    required String to,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return TranslationResult(
      translation: 'Hola, ¿cómo estás?',
      pronunciation: 'oh-lah, KOH-moh ehs-TAHS',
      explanation:
          'A casual Spanish greeting meaning "Hi, how are you?" Used among friends and in informal settings.',
      examples: ['Hola, ¿cómo estás hoy?', 'Hola, ¿cómo estás, María?'],
    );
  }
}
