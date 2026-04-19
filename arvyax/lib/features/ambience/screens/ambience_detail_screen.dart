import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/ambience.dart';
import '../../../data/repositories/ambience_repository.dart';
import '../../player/providers/session_provider.dart';
import '../../../shared/widgets/tag_chip.dart';

class AmbienceDetailScreen extends ConsumerWidget {
  final String ambienceId;

  const AmbienceDetailScreen({super.key, required this.ambienceId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ambiencesAsync = ref.watch(ambienceRepositoryProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: FutureBuilder<List<Ambience>>(
        future: ambiencesAsync.getAmbiences(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final ambience = snapshot.data!.firstWhere((a) => a.id == ambienceId);

          return Column(
            children: [
              _HeaderImage(ambience: ambience),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TagChip(label: ambience.tag),
                          const Spacer(),
                          const Icon(Icons.timer_outlined, size: 16, color: Colors.white54),
                          const SizedBox(width: 4),
                          Text(
                            '${ambience.durationMinutes} minutes',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white54,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        ambience.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              height: 1.6,
                              color: Colors.white70,
                            ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'SENSORY RECIPE',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ambience.sensoryChips.map((chip) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              chip,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          );
                        }).toList(),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton(
                          onPressed: () {
                            ref.read(sessionProvider.notifier).startSession(ambience);
                            context.push('/player');
                          },
                          child: const Text('Start Session'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderImage extends StatelessWidget {
  final Ambience ambience;

  const _HeaderImage({required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      width: double.infinity,
      decoration: BoxDecoration(
        color: _getColor(ambience.imagePlaceholder),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.transparent,
                    Colors.black.withOpacity(0.6),
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Hero(
              tag: 'icon_${ambience.id}',
              child: Icon(
                _getIcon(ambience.imagePlaceholder),
                size: 80,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 24,
            right: 24,
            child: Text(
              ambience.title,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColor(String type) {
    switch (type) {
      case 'forest': return Colors.green.shade900;
      case 'rain': return Colors.blue.shade900;
      case 'desert': return Colors.orange.shade900;
      case 'ocean': return Colors.cyan.shade900;
      case 'zen': return Colors.teal.shade900;
      case 'space': return Colors.indigo.shade900;
      default: return Colors.grey.shade900;
    }
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'forest': return Icons.forest;
      case 'rain': return Icons.water_drop;
      case 'desert': return Icons.wb_sunny;
      case 'ocean': return Icons.waves;
      case 'zen': return Icons.spa;
      case 'space': return Icons.auto_awesome;
      default: return Icons.image;
    }
  }
}
