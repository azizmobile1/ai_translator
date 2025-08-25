
import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';

abstract class TranslationState {}

class TranslationInitial extends TranslationState {}

class TranslationLoading extends TranslationState {}

class TranslationSuccess extends TranslationState {
  final TranslationResult result;
  TranslationSuccess(this.result);
}

class TranslationFailure extends TranslationState {
  final String message;
  TranslationFailure(this.message);
}
