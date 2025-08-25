import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';
import 'package:ai_translater/features/translate/domain/repository/translation_repository.dart';

class TranslateText {
  final TranslationRepository repository;
  TranslateText(this.repository);

  Future<TranslationResult> call(
    String text, {
    required String from,
    required String to,
  }) {
    return repository.translate(text, from: from, to: to);
  }
}
