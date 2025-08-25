import 'package:ai_translater/features/translate/presentation/widgets/glass_card.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true, backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          GlassCard(
            child: Row(children: [
              CircleAvatar(radius: 28, backgroundColor: cs.primaryContainer, child: const Icon(Icons.person)),
              const SizedBox(width: 12),
              const Expanded(child: Text('Guest User')),
              FilledButton.tonal(onPressed: () {}, child: const Text('Sign in')),
            ]),
          ),
          const SizedBox(height: 12),
          GlassCard(child: ListTile(leading: const Icon(Icons.language), title: const Text('App language'), trailing: const Text('English'))),
          const SizedBox(height: 8),
          GlassCard(child: ListTile(leading: const Icon(Icons.volume_up), title: const Text('Speech rate'), trailing: const Text('0.9x'))),
          const SizedBox(height: 8),
          GlassCard(child: ListTile(leading: const Icon(Icons.dark_mode_outlined), title: const Text('Theme'), trailing: const Text('System'))),
          const Spacer(),
          Text('LinguaAI v0.1 • Demo build', style: Theme.of(context).textTheme.bodySmall),
        ]),
      ),
    );
  }
}
