import 'package:ai_translater/features/translate/domain/entities/translation_result.dart';
import 'package:flutter/material.dart';

class TranslationResultCard extends StatelessWidget {
  final TranslationResult result;
  final VoidCallback onSpeak;
  final VoidCallback onSave;
  final bool saving;

  const TranslationResultCard({
    super.key,
    required this.result,
    required this.onSpeak,
    required this.onSave,
    this.saving = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Translation: ${result.translation}', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Pronunciation: ${result.pronunciation}'),
            const SizedBox(height: 8),
            Text('Explanation: ${result.explanation}'),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(onPressed: onSpeak, icon: const Icon(Icons.volume_up), label: const Text('Speak')),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: saving ? null : onSave,
                  icon: saving ? const CircularProgressIndicator(strokeWidth: 2) : const Icon(Icons.bookmark),
                  label: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
