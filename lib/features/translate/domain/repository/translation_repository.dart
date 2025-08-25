import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';

abstract class TranslationRepository {
  Future<TranslationResult> translate(
    String text, {
    required String from,
    required String to,
  });
}
