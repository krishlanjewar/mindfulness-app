import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/session_provider.dart';
import '../../../data/repositories/ambience_repository.dart';
import '../../../data/models/ambience.dart';

class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    if (session.ambienceId == null) return const SizedBox.shrink();

    final ambiencesAsync = ref.watch(ambienceRepositoryProvider);

    return FutureBuilder<List<Ambience>>(
      future: ambiencesAsync.getAmbiences(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();

        final ambience = snapshot.data!.firstWhere((a) => a.id == session.ambienceId);
        final totalSeconds = ambience.durationMinutes * 60;
        final progress = (session.elapsedSeconds / totalSeconds).clamp(0.0, 1.0);

        return GestureDetector(
          onTap: () => context.push('/player'),
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _getColor(ambience.imagePlaceholder),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _getIcon(ambience.imagePlaceholder),
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ambience.title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              ambience.tag,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: Colors.white54,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          session.isPlaying ? Icons.pause : Icons.play_arrow,
                        ),
                        onPressed: () => ref.read(sessionProvider.notifier).togglePlay(),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => ref.read(sessionProvider.notifier).endSession(),
                      ),
                    ],
                  ),
                ),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 2,
                  backgroundColor: Colors.white10,
                ),
              ],
            ),
          ),
        );
      },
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
