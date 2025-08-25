import 'package:flutter/material.dart';

class TipsStrip extends StatelessWidget {
  const TipsStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      'Tap Speak to dictate quickly',
      'Long-press Save to choose folder (todo)',
      'Try swapping languages',
    ];
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (ctx, i) => _Pill(text: tips[i]),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: ShapeDecoration(
        color: cs.surfaceVariant.withOpacity(0.8),
        shape: const StadiumBorder(),
      ),
      child: Text(text),
    );
  }
}
