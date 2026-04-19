import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/journal_provider.dart';
import '../../player/providers/session_provider.dart';
import '../../../data/repositories/ambience_repository.dart';
import '../../../shared/widgets/mood_selector.dart';

class ReflectionScreen extends ConsumerStatefulWidget {
  const ReflectionScreen({super.key});

  @override
  ConsumerState<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends ConsumerState<ReflectionScreen> {
  final _textController = TextEditingController();
  String? _selectedMood;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a mood')),
      );
      return;
    }

    final session = ref.read(sessionProvider);
    String title = "Mindfulness Session";
    
    if (session.ambienceId != null) {
      final ambiences = await ref.read(ambienceRepositoryProvider).getAmbiences();
      final ambience = ambiences.firstWhere((a) => a.id == session.ambienceId);
      title = ambience.title;
    }
    
    await ref.read(journalProvider.notifier).saveEntry(
      ambienceTitle: title,
      mood: _selectedMood!,
      text: _textController.text,
    );

    ref.read(sessionProvider.notifier).clearSession();

    if (mounted) {
      context.pushReplacement('/history');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflection'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "What is gently present with you right now?",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 32),
            Text(
              'YOUR MOOD',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    letterSpacing: 2,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            const SizedBox(height: 12),
            MoodSelector(
              selectedMood: _selectedMood,
              onMoodSelected: (mood) => setState(() => _selectedMood = mood),
            ),
            const SizedBox(height: 32),
            Text(
              'YOUR THOUGHTS',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    letterSpacing: 2,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _textController,
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Type your reflection here...',
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: _save,
                child: const Text('Save Reflection'),
              ),
            ),
            TextButton(
              onPressed: () => context.pushReplacement('/'),
              child: const Center(child: Text('Skip for now')),
            ),
          ],
        ),
      ),
    );
  }
}
