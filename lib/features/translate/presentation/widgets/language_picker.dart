import 'package:ai_translater/features/translate/presentation/widgets/glass_card.dart';
import 'package:flutter/material.dart';

class LanguagePicker extends StatelessWidget {
  final String from;
  final String to;
  final ValueChanged<String> onFromChanged;
  final ValueChanged<String> onToChanged;
  final VoidCallback onSwap;

  const LanguagePicker({
    super.key,
    required this.from,
    required this.to,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onSwap,
  });

  static const langs = [
    'English',
    'Spanish',
    'French',
    'German',
    'Italian',
    'Russian',
    'Uzbek',
    'Turkish',
    'Arabic',
    'Chinese',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _LangDropdown(value: from, options: langs, onChanged: onFromChanged)),
        const SizedBox(width: 12),
        IconButton.filledTonal(onPressed: onSwap, icon: const Icon(Icons.swap_horiz)),
        const SizedBox(width: 12),
        Expanded(child: _LangDropdown(value: to, options: langs, onChanged: onToChanged)),
      ],
    );
  }
}

class _LangDropdown extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const _LangDropdown({required this.value, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: options.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}
