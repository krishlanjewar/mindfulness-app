import 'package:hive/hive.dart';

part 'session_state.g.dart';

@HiveType(typeId: 1)
class SessionState extends HiveObject {
  @HiveField(0)
  final String? ambienceId;

  @HiveField(1)
  final int elapsedSeconds;

  @HiveField(2)
  final bool isPlaying;

  SessionState({
    this.ambienceId,
    this.elapsedSeconds = 0,
    this.isPlaying = false,
  });
}
