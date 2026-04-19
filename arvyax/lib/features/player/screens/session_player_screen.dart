import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/session_provider.dart';
import '../../../data/repositories/ambience_repository.dart';
import '../../../data/models/ambience.dart';
import '../../../shared/utils/duration_formatter.dart';

class SessionPlayerScreen extends ConsumerStatefulWidget {
  const SessionPlayerScreen({super.key});

  @override
  ConsumerState<SessionPlayerScreen> createState() => _SessionPlayerScreenState();
}

class _SessionPlayerScreenState extends ConsumerState<SessionPlayerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;

  @override
  void initState() {
    super.initState();
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _breathingAnimation = Tween<double>(begin: 0.1, end: 0.4).animate(
      CurvedAnimation(parent: _breathingController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathingController.dispose();
    super.dispose();
  }

  void _showEndSessionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Session?'),
        content: const Text('Would you like to end your mindfulness session now?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(sessionProvider.notifier).endSession();
              context.pushReplacement('/reflection');
            },
            child: const Text('End'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);
    final ambiencesAsync = ref.watch(ambienceRepositoryProvider);

    if (session.ambienceId == null) {
      return const Scaffold(body: Center(child: Text("No active session")));
    }

    return FutureBuilder<List<Ambience>>(
      future: ambiencesAsync.getAmbiences(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.shrink();

        final ambience = snapshot.data!.firstWhere((a) => a.id == session.ambienceId);
        final totalDurationSeconds = ambience.durationMinutes * 60;
        final remainingSeconds = totalDurationSeconds - session.elapsedSeconds;

        // Auto-navigate to reflection when timer ends
        if (remainingSeconds <= 0 && mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(sessionProvider.notifier).endSession();
            context.pushReplacement('/reflection');
          });
        }

        return Scaffold(
          body: Stack(
            children: [
              // Breathing Gradient Background
              AnimatedBuilder(
                animation: _breathingAnimation,
                builder: (context, child) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.center,
                        radius: 1.5,
                        colors: [
                          Theme.of(context).primaryColor.withOpacity(_breathingAnimation.value),
                          const Color(0xFF0D0D0D),
                        ],
                      ),
                    ),
                  );
                },
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        'SESSION ACTIVE',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              letterSpacing: 4,
                              color: Theme.of(context).primaryColor,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ambience.title,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const Spacer(),
                      // Large Timer Display
                      Text(
                        formatDuration(Duration(seconds: remainingSeconds.clamp(0, totalDurationSeconds))),
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: 72,
                              fontWeight: FontWeight.w200,
                            ),
                      ),
                      const Spacer(),
                      // Player Controls
                      StreamBuilder<Duration>(
                        stream: ref.read(sessionProvider.notifier).positionStream,
                        builder: (context, snapshot) {
                          final position = snapshot.data ?? Duration.zero;
                          return Column(
                            children: [
                              Slider(
                                value: position.inSeconds.toDouble(),
                                max: totalDurationSeconds.toDouble(),
                                onChanged: (value) {
                                  ref.read(sessionProvider.notifier).seek(Duration(seconds: value.toInt()));
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(formatDuration(position)),
                                    Text(formatDuration(Duration(seconds: totalDurationSeconds))),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            iconSize: 64,
                            icon: Icon(
                              session.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                            ),
                            onPressed: () => ref.read(sessionProvider.notifier).togglePlay(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                      TextButton(
                        onPressed: _showEndSessionDialog,
                        child: Text(
                          'END SESSION',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
