import 'package:ai_translater/features/translate/data/repository/phrase_repository_impl.dart';
import 'package:ai_translater/features/translate/data/repository/translation_repository_impl.dart';
import 'package:ai_translater/features/translate/data/source/phrase_storage.dart';
import 'package:ai_translater/features/translate/data/source/speech_input_service.dart';
import 'package:ai_translater/features/translate/data/source/translation_service.dart';
import 'package:ai_translater/features/translate/data/source/tts_service.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';
import 'package:ai_translater/features/translate/domain/repository/translation_repository.dart';
import 'package:ai_translater/features/translate/domain/usecases/get_phrases.dart';
import 'package:ai_translater/features/translate/domain/usecases/save_phrase.dart';
import 'package:ai_translater/features/translate/domain/usecases/translate_text.dart';
import 'package:ai_translater/features/translate/presentation/state/translation_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<TranslationService>(() => MockTranslationService());
  sl.registerLazySingleton<TTSService>(() => MockTTSService());
  sl.registerLazySingleton<SpeechInputService>(() => MockSpeechInputService());
  sl.registerLazySingleton<PhraseStorage>(() => InMemoryPhraseStorage());

  sl.registerLazySingleton<TranslationRepository>(
    () => TranslationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<PhraseRepository>(() => PhraseRepositoryImpl(sl()));

  sl.registerLazySingleton(() => TranslateText(sl()));
  sl.registerLazySingleton(() => SavePhrase(sl()));
  sl.registerLazySingleton(() => GetPhrases(sl()));

  sl.registerFactory(
    () => TranslationCubit(
      translateText: sl(),
      savePhrase: sl(),
      getPhrases: sl(),
    ),
  );
}
