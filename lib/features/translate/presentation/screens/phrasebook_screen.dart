import 'package:ai_translater/features/translate/domain/entities/phrase.dart';
import 'package:ai_translater/features/translate/domain/repository/phrase_repository.dart';
import 'package:ai_translater/features/translate/presentation/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class PhrasebookScreen extends StatefulWidget {
  const PhrasebookScreen({super.key});

  @override
  State<PhrasebookScreen> createState() => _PhrasebookScreenState();
}

class _PhrasebookScreenState extends State<PhrasebookScreen> {
  final _repo = GetIt.I<PhraseRepository>();
  List<Phrase> _items = [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final all = await _repo.getAllPhrases();
    setState(() {
      _items = all;
      _loading = false;
    });
  }

  Future<void> _toggleFav(Phrase p) async {
    await _repo.updatePhrase(p.copyWith(isFavorite: !p.isFavorite));
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _items.where((e) => e.matches(_query)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Phrasebook'), centerTitle: true, backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search phrasebook…', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16)))),
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : filtered.isEmpty
                      ? const _EmptyState(title: 'No phrases yet', subtitle: 'Translate and save your first phrase!')
                      : ListView.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (ctx, i) => _PhraseTile(p: filtered[i], onFav: () => _toggleFav(filtered[i])),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhraseTile extends StatelessWidget {
  final Phrase p;
  final VoidCallback onFav;
  const _PhraseTile({required this.p, required this.onFav});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GlassCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.translation, style: Theme.of(context).textTheme.titleMedium),
            Text(p.source, style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(height: 6),
            if (p.pronunciation.isNotEmpty) Text('Pronunciation: ${p.pronunciation}', style: TextStyle(color: cs.onSurfaceVariant)),
          ])),
          IconButton(onPressed: onFav, icon: Icon(p.isFavorite ? Icons.bookmark : Icons.bookmark_border))
        ],
      ),
    );
  }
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
