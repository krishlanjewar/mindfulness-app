import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio/just_audio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../data/models/ambience.dart';
import '../../../data/models/session_state.dart';
import '../../../data/repositories/ambience_repository.dart';

part 'session_provider.g.dart';

@riverpod
class Session extends _$Session {
  late AudioPlayer _player;
  Timer? _timer;
  
  static const String boxName = 'session_state';

  @override
  SessionState build() {
    _player = AudioPlayer();
    _player.setLoopMode(LoopMode.one);
    
    // Cleanup on dispose
    ref.onDispose(() {
      _player.dispose();
      _timer?.cancel();
    });

    // Listen to player state to sync isPlaying
    _player.playingStream.listen((playing) {
      if (state.ambienceId != null) {
        state = SessionState(
          ambienceId: state.ambienceId,
          elapsedSeconds: state.elapsedSeconds,
          isPlaying: playing,
        );
        _persist();
      }
    });

    _restore();
    return SessionState();
  }

  Future<void> _restore() async {
    final box = Hive.box<SessionState>(boxName);
    final saved = box.get('current');
    if (saved != null) {
      state = saved;
      if (saved.ambienceId != null) {
        final ambiences = await ref.read(ambienceRepositoryProvider).getAmbiences();
        final ambience = ambiences.firstWhere((a) => a.id == saved.ambienceId);
        await _player.setAsset(ambience.audioAsset);
        // We don't auto-play on restore for UX reasons, but we keep elapsed time
        await _player.seek(Duration(seconds: saved.elapsedSeconds));
      }
    }
  }

  void _persist() {
    Hive.box<SessionState>(boxName).put('current', state);
  }

  Future<void> startSession(Ambience ambience) async {
    state = SessionState(ambienceId: ambience.id, elapsedSeconds: 0, isPlaying: true);
    await _player.setAsset(ambience.audioAsset);
    await _player.play();
    _startTimer();
    _persist();
  }

  void togglePlay() {
    if (_player.playing) {
      _player.pause();
      _timer?.cancel();
    } else {
      _player.play();
      _startTimer();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      state = SessionState(
        ambienceId: state.ambienceId,
        elapsedSeconds: state.elapsedSeconds + 1,
        isPlaying: _player.playing,
      );
      _persist();

      // Check if session finished
      final ambiences = await ref.read(ambienceRepositoryProvider).getAmbiences();
      final ambience = ambiences.firstWhere((a) => a.id == state.ambienceId);
      if (state.elapsedSeconds >= ambience.durationMinutes * 60) {
        _timer?.cancel();
        _player.stop();
        // Navigation handled by the UI listening to state or via callback
      }
    });
  }

  Future<void> seek(Duration position) async {
    await _player.seek(position);
    state = SessionState(
      ambienceId: state.ambienceId,
      elapsedSeconds: position.inSeconds,
      isPlaying: _player.playing,
    );
    _persist();
  }

  Future<void> endSession() async {
    await _player.stop();
    _timer?.cancel();
    state = SessionState(
      ambienceId: state.ambienceId, // Keep it for the reflection screen
      elapsedSeconds: state.elapsedSeconds,
      isPlaying: false,
    );
    _persist();
  }

  Future<void> clearSession() async {
    state = SessionState();
    _persist();
  }

  Stream<Duration> get positionStream => _player.positionStream;
}
