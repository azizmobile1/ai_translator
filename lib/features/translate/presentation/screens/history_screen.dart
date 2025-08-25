import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';
import 'package:ai_translater/features/translate/presentation/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = GetIt.I<PhraseRepository>();
    return Scaffold(
      appBar: AppBar(title: const Text('History'), centerTitle: true, backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: FutureBuilder<List<Phrase>>(
          future: repo.getAllPhrases(),
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final data = List<Phrase>.from(snap.data!);
            data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
            if (data.isEmpty) return const _EmptyState(title: 'No history yet', subtitle: 'Your recent translations will appear here.');
            return ListView.separated(
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) => _HistoryTile(p: data[i]),
            );
          },
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final Phrase p;
  const _HistoryTile({required this.p});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text('${p.from} → ${p.to}')),
          Text(_ago(p.createdAt), style: Theme.of(context).textTheme.bodySmall),
        ]),
        const SizedBox(height: 6),
        Text(p.translation, style: Theme.of(context).textTheme.titleMedium),
        Text(p.source, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
      ]),
    );
  }
}

String _ago(DateTime dt) {
  final d = DateTime.now().difference(dt);
  if (d.inMinutes < 1) return 'now';
  if (d.inMinutes < 60) return '${d.inMinutes}m ago';
  if (d.inHours < 24) return '${d.inHours}h ago';
  return '${d.inDays}d ago';
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  const _EmptyState({required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.inbox_outlined, size: 64),
      const SizedBox(height: 12),
      Text(title, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 4),
      Text(subtitle, textAlign: TextAlign.center),
    ]);
  }
}
