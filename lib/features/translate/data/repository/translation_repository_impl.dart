import 'package:ai_translater/features/translate/data/source/translation_service.dart';
import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';
import 'package:ai_translater/features/translate/domain/repository/translation_repository.dart';

class TranslationRepositoryImpl implements TranslationRepository {
  final TranslationService service;
  TranslationRepositoryImpl(this.service);

  @override
  Future<TranslationResult> translate(
    String text, {
    required String from,
    required String to,
  }) async {
    final res = await service.translateWithExplain(text, from: from, to: to);
    return res;
  }
}
