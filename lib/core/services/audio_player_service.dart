import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  final service = AudioPlayerService();
  ref.onDispose(() => service.dispose());
  return service;
});

class AudioPlayerService {
  final AudioPlayer _soundscapePlayer = AudioPlayer();
  final AudioPlayer _voiceCoachPlayer = AudioPlayer();

  AudioPlayer get soundscapePlayer => _soundscapePlayer;
  AudioPlayer get voiceCoachPlayer => _voiceCoachPlayer;

  /// Plays ambient soundscapes (Gentle Rain, Soft Piano, Forest Stream)
  /// with looping in background.
  Future<void> playSoundscape(String assetPath) async {
    try {
      await _soundscapePlayer.setAsset(assetPath);
      await _soundscapePlayer.setLoopMode(LoopMode.one);
      await _soundscapePlayer.play();
    } catch (e) {
      // Handle audio loading exception
    }
  }

  Future<void> stopSoundscape() async {
    await _soundscapePlayer.stop();
  }

  /// Voice Coach rep announcement
  Future<void> speakVoiceCue(String cueAssetPath) async {
    try {
      await _voiceCoachPlayer.setAsset(cueAssetPath);
      await _voiceCoachPlayer.play();
    } catch (e) {
      // Handle audio loading exception
    }
  }

  /// Keep screen awake during workouts
  Future<void> enableWorkoutWakelock() async {
    await WakelockPlus.enable();
  }

  Future<void> disableWorkoutWakelock() async {
    await WakelockPlus.disable();
  }

  void dispose() {
    _soundscapePlayer.dispose();
    _voiceCoachPlayer.dispose();
  }
}
