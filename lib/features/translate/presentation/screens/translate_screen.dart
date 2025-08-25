import 'package:ai_translater/features/translate/data/models/phrase_model.dart';
import 'package:ai_translater/features/translate/data/source/phrase_storage.dart';
import 'package:ai_translater/features/translate/data/source/speech_input_service.dart';
import 'package:ai_translater/features/translate/data/source/tts_service.dart';
import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';
import 'package:ai_translater/features/translate/presentation/state/translation_cubit.dart';
import 'package:ai_translater/features/translate/presentation/state/translation_state.dart';
import 'package:ai_translater/features/translate/presentation/widgets/glass_card.dart';
import 'package:ai_translater/features/translate/presentation/widgets/language_picker.dart';
import 'package:ai_translater/features/translate/presentation/widgets/tips_strip.dart';
import 'package:ai_translater/features/translate/presentation/widgets/translation_result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  final _sourceCtrl = TextEditingController();
  final _sl = GetIt.instance;
  bool _saving = false;

  Future<void> _onMic(String from) async {
    final speech = _sl<SpeechInputService>();
    final text = await speech.captureOnce(language: from);
    if (!mounted) return;
    if (text.isNotEmpty) setState(() => _sourceCtrl.text = text);
  }

  Future<void> _speak(String to, TranslationResult res) async {
    await _sl<TTSService>().speak(res.translation, language: to);
  }

  Future<void> _save(String from, String to, TranslationResult res) async {
    if (_saving) return;
    setState(() => _saving = true);
    final repo = _sl<PhraseStorage>();
    await repo.savePhrase(
      PhraseModel.fromEntity(
        Phrase(
          id: UniqueKey().toString(),
          source: _sourceCtrl.text.trim(),
          translation: res.translation,
          pronunciation: res.pronunciation,
          explanation: res.explanation,
          from: from,
          to: to,
          isFavorite: true,
          createdAt: DateTime.now(),
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Saved to Phrasebook ✓')));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<TranslationCubit>(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<TranslationCubit>();
          return Scaffold(
            appBar: AppBar(
              title: const Text('Translate'),
              centerTitle: true,
              backgroundColor: Colors.transparent,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LanguagePicker(
                    from: cubit.from,
                    to: cubit.to,
                    onSwap: cubit.swapLanguages,
                    onFromChanged: (v) => cubit.setFrom(v),
                    onToChanged: (v) => cubit.setTo(v),
                  ),
                  const SizedBox(height: 16),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _sourceCtrl,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'Type or dictate a phrase…',
                            border: InputBorder.none,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FilledButton.tonalIcon(
                              onPressed: () => _onMic(cubit.from),
                              icon: const Icon(Icons.mic_none),
                              label: const Text('Speak'),
                            ),
                            FilledButton.icon(
                              onPressed: () =>
                                  cubit.translate(_sourceCtrl.text),
                              icon: const Icon(Icons.translate),
                              label: const Text('Translate'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<TranslationCubit, TranslationState>(
                    builder: (context, state) {
                      if (state is TranslationLoading) {
                        return GlassCard(
                          child: Row(
                            children: const [
                              SizedBox(width: 8),
                              CircularProgressIndicator(),
                              SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  'Translating and generating explanation…',
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      if (state is TranslationSuccess) {
                        final res = state.result;
                        return TranslationResultCard(
                          result: res,
                          onSpeak: () => _speak(cubit.to, res),
                          onSave: () => _save(cubit.from, cubit.to, res),
                          saving: _saving,
                        );
                      }
                      if (state is TranslationFailure) {
                        return GlassCard(child: Text(state.message));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 24),
                  Text('Tips', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const TipsStrip(),
                ],
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            floatingActionButton: GlassBar(
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Paste from clipboard (todo)'),
                      ),
                    ),
                    icon: const Icon(Icons.content_paste),
                  ),
                  const Spacer(),
                  FilledButton.tonalIcon(
                    onPressed: () {},
                    icon: const Icon(Icons.run_circle_outlined),
                    label: const Text('Practice'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.quiz_outlined),
                    label: const Text('Quiz'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}  